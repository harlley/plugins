export type Coach = {
  draft: string
  lang: 'pt' | 'en' | 'other'
  translation: string
  corrected: string
  tips: string[]
  isSaved?: boolean
}

export type Status = 'idle' | 'busy' | 'error'

declare module 'claude-code' {
  interface PluginState {
    fluencylog: {
      coach: Coach | null
      status: Status
      isPaused: boolean
    }
  }
}
