import { createClient } from './client'
import type { User, Profile, Idea, Application, Message, MessageThread } from '@/lib/types'

export const supabase = createClient()

// Auth utilities
export const auth = {
  async signUp(email: string, password: string, metadata?: Record<string, unknown>) {
    const { data, error } = await supabase.auth.signUp({
      email,
      password,
      options: {
        data: metadata
      }
    })
    return { data, error }
  },

  async signIn(email: string, password: string) {
    const { data, error } = await supabase.auth.signInWithPassword({
      email,
      password
    })
    return { data, error }
  },

  async signOut() {
    const { error } = await supabase.auth.signOut()
    return { error }
  },

  async getCurrentUser() {
    const { data: { user }, error } = await supabase.auth.getUser()
    return { user, error }
  },

  async updateUser(updates: Record<string, unknown>) {
    const { data, error } = await supabase.auth.updateUser(updates)
    return { data, error }
  }
}

// User utilities
export const users = {
  async getProfile(userId: string) {
    const { data, error } = await supabase
      .from('profiles')
      .select('*')
      .eq('user_id', userId)
      .single()
    return { data, error }
  },

  async updateProfile(userId: string, updates: Partial<Profile>) {
    const { data, error } = await supabase
      .from('profiles')
      .update(updates)
      .eq('user_id', userId)
      .select()
      .single()
    return { data, error }
  },

  async getUserRoles(userId: string) {
    const { data, error } = await supabase
      .from('user_roles')
      .select('role')
      .eq('user_id', userId)
    return { data, error }
  }
}

// Idea utilities
export const ideas = {
  async getAll(filters?: {
    idea_level?: string
    industry?: string
    tags?: string[]
    search?: string
    limit?: number
    offset?: number
  }) {
    let query = supabase
      .from('ideas')
      .select(`
        *,
        profiles!ideas_owner_id_fkey (
          full_name,
          avatar_url,
          title
        )
      `)
      .eq('status', 'active')
      .order('created_at', { ascending: false })

    if (filters?.idea_level) {
      query = query.eq('idea_level', filters.idea_level)
    }

    if (filters?.industry) {
      query = query.eq('industry', filters.industry)
    }

    if (filters?.tags && filters.tags.length > 0) {
      query = query.overlaps('tags', filters.tags)
    }

    if (filters?.search) {
      query = query.textSearch('title,one_liner,description', filters.search)
    }

    if (filters?.limit) {
      query = query.limit(filters.limit)
    }

    if (filters?.offset) {
      query = query.range(filters.offset, filters.offset + (filters.limit || 20) - 1)
    }

    const { data, error } = await query
    return { data, error }
  },

  async getById(id: string) {
    const { data, error } = await supabase
      .from('ideas')
      .select(`
        *,
        profiles!ideas_owner_id_fkey (
          full_name,
          avatar_url,
          title,
          bio,
          skills,
          reputation_score
        ),
        idea_attachments (*)
      `)
      .eq('id', id)
      .single()
    return { data, error }
  },

  async create(idea: Omit<Idea, 'id' | 'created_at' | 'updated_at'>) {
    const { data, error } = await supabase
      .from('ideas')
      .insert(idea)
      .select()
      .single()
    return { data, error }
  },

  async update(id: string, updates: Partial<Idea>) {
    const { data, error } = await supabase
      .from('ideas')
      .update(updates)
      .eq('id', id)
      .select()
      .single()
    return { data, error }
  },

  async delete(id: string) {
    const { data, error } = await supabase
      .from('ideas')
      .update({ deleted_at: new Date().toISOString() })
      .eq('id', id)
    return { data, error }
  },

  async incrementViewCount(id: string) {
    const { data, error } = await supabase.rpc('increment_view_count', { idea_id: id })
    return { data, error }
  }
}

// Application utilities
export const applications = {
  async create(application: Omit<Application, 'id' | 'created_at' | 'updated_at'>) {
    const { data, error } = await supabase
      .from('applications')
      .insert(application)
      .select()
      .single()
    return { data, error }
  },

  async update(id: string, updates: Partial<Application>) {
    const { data, error } = await supabase
      .from('applications')
      .update(updates)
      .eq('id', id)
      .select()
      .single()
    return { data, error }
  },

  async getByIdea(ideaId: string) {
    const { data, error } = await supabase
      .from('applications')
      .select(`
        *,
        profiles!applications_applicant_id_fkey (
          full_name,
          avatar_url,
          title,
          skills
        )
      `)
      .eq('idea_id', ideaId)
      .order('created_at', { ascending: false })
    return { data, error }
  },

  async getByUser(userId: string) {
    const { data, error } = await supabase
      .from('applications')
      .select(`
        *,
        ideas (
          title,
          one_liner,
          status
        )
      `)
      .eq('applicant_id', userId)
      .order('created_at', { ascending: false })
    return { data, error }
  }
}

// NDA utilities
export const nda = {
  async createConsent(consent: {
    idea_id: string
    user_id: string
    ip_address?: string
    user_agent?: string
    consent_text?: string
  }) {
    const { data, error } = await supabase
      .from('nda_consents')
      .insert(consent)
      .select()
      .single()
    return { data, error }
  },

  async hasConsent(ideaId: string, userId: string) {
    const { data, error } = await supabase
      .from('nda_consents')
      .select('id')
      .eq('idea_id', ideaId)
      .eq('user_id', userId)
      .single()
    return { data: !!data, error }
  }
}

// Message utilities
export const messages = {
  async getThreads(userId: string) {
    const { data, error } = await supabase
      .from('message_threads')
      .select(`
        *,
        ideas (title, one_liner),
        messages!inner (
          content,
          created_at,
          sender_id,
          profiles!messages_sender_id_fkey (full_name, avatar_url)
        )
      `)
      .contains('participant_ids', [userId])
      .order('last_message_at', { ascending: false })
    return { data, error }
  },

  async getMessages(threadId: string, limit = 50, offset = 0) {
    const { data, error } = await supabase
      .from('messages')
      .select(`
        *,
        profiles!messages_sender_id_fkey (full_name, avatar_url)
      `)
      .eq('thread_id', threadId)
      .order('created_at', { ascending: false })
      .range(offset, offset + limit - 1)
    return { data, error }
  },

  async sendMessage(message: {
    thread_id: string
    sender_id: string
    content: string
  }) {
    const { data, error } = await supabase
      .from('messages')
      .insert(message)
      .select()
      .single()
    return { data, error }
  },

  async markAsRead(messageId: string) {
    const { data, error } = await supabase
      .from('messages')
      .update({ is_read: true, read_at: new Date().toISOString() })
      .eq('id', messageId)
    return { data, error }
  }
}

// Storage utilities
export const storage = {
  async uploadFile(bucket: string, path: string, file: File) {
    const { data, error } = await supabase.storage
      .from(bucket)
      .upload(path, file)
    return { data, error }
  },

  async getPublicUrl(bucket: string, path: string) {
    const { data } = supabase.storage
      .from(bucket)
      .getPublicUrl(path)
    return data
  },

  async deleteFile(bucket: string, path: string) {
    const { data, error } = await supabase.storage
      .from(bucket)
      .remove([path])
    return { data, error }
  }
}

// Notification utilities
export const notifications = {
  async getByUser(userId: string, unreadOnly = false) {
    let query = supabase
      .from('notifications')
      .select('*')
      .eq('user_id', userId)
      .order('created_at', { ascending: false })

    if (unreadOnly) {
      query = query.eq('is_read', false)
    }

    const { data, error } = await query
    return { data, error }
  },

  async markAsRead(notificationId: string) {
    const { data, error } = await supabase
      .from('notifications')
      .update({ is_read: true, read_at: new Date().toISOString() })
      .eq('id', notificationId)
    return { data, error }
  },

  async create(notification: {
    user_id: string
    type: string
    title?: string
    content?: string
    data?: Record<string, unknown>
  }) {
    const { data, error } = await supabase
      .from('notifications')
      .insert(notification)
      .select()
      .single()
    return { data, error }
  }
}
