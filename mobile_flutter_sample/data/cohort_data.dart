import 'package:flutter/material.dart';

/// US-localized cohort, mentor, lesson, and schedule data for EduPulse LMS.
class CohortData {
  CohortData._();

  static const String brandName = 'EduPulse';
  static const String studioName = 'NdroidHub Studio';
  static const String supportEmail = 'ndroidhub@tuta.io';

  static const StudentProfile currentUser = StudentProfile(
    name: 'Alex Morgan',
    initials: 'AM',
    role: 'Product Design & Front-End Fellow',
    city: 'San Francisco, CA',
    timezone: 'PST',
    cohort: 'Winter Cohort \'26',
    xp: 4820,
    streakDays: 14,
    hoursSpent: '21:30',
    completionRate: 0.78,
  );

  static const List<MentorInfo> mentors = [
    MentorInfo(
      id: 'm1',
      name: 'Sarah Jenkins',
      initials: 'SJ',
      role: 'Staff Front-End Architect',
      company: 'Stripe • San Francisco',
      timezone: 'PST',
      rating: 4.95,
      sessionsCount: 142,
      hourlyRate: 120,
      accentColor: Color(0xFF4ADE80),
      bio:
          'Former design systems lead with 10+ years building accessible React, Flutter, and TypeScript apps.',
      tags: ['React 19', 'Design Systems', 'TypeScript'],
      isOnline: true,
    ),
    MentorInfo(
      id: 'm2',
      name: 'Marcus Vance',
      initials: 'MV',
      role: 'Principal Product Designer',
      company: 'Linear • New York',
      timezone: 'EST',
      rating: 4.92,
      sessionsCount: 98,
      hourlyRate: 135,
      accentColor: Color(0xFF3B82F6),
      bio:
          'Specializes in 0-to-1 product architecture, Figma token pipelines, and high-craft micro-interactions.',
      tags: ['Figma', 'Product Strategy', 'UI Craft'],
      isOnline: true,
    ),
    MentorInfo(
      id: 'm3',
      name: 'Elena Rostova',
      initials: 'ER',
      role: 'Senior AI & Full-Stack Lead',
      company: 'Vercel • Seattle',
      timezone: 'PST',
      rating: 4.89,
      sessionsCount: 116,
      hourlyRate: 140,
      accentColor: Color(0xFFEC4899),
      bio:
          'Mentors cohort fellows on edge APIs, streaming LLM interfaces, and production CI/CD workflows.',
      tags: ['Next.js', 'AI UX', 'System Design'],
      isOnline: false,
    ),
    MentorInfo(
      id: 'm4',
      name: 'David Miller',
      initials: 'DM',
      role: 'Engineering Manager',
      company: 'Atlassian • Austin',
      timezone: 'EST',
      rating: 4.90,
      sessionsCount: 84,
      hourlyRate: 115,
      accentColor: Color(0xFFF59E0B),
      bio:
          'Helps fellows prepare for staff-level architecture reviews, portfolio storytelling, and technical interviews.',
      tags: ['Career Growth', 'Code Review', 'Architecture'],
      isOnline: true,
    ),
  ];

  static const List<ActiveLesson> activeLessons = [
    ActiveLesson(
      id: 'l1',
      title: 'Intro to Front-End Development',
      subtitle: '28 lessons • 17 hours',
      lessonsLeft: '5 lessons left',
      progress: 0.82,
      totalSegments: 10,
      filledSegments: 8,
      mentor: 'Sarah Jenkins',
      badgeColor: Color(0xFF4ADE80),
      badgeBg: Color(0xFFD8F8B8),
      icon: Icons.code_rounded,
      avatars: ['AM', 'SJ', 'MV', 'ER'],
      extraCount: 18,
    ),
    ActiveLesson(
      id: 'l2',
      title: 'Digital Product Creation',
      subtitle: '24 lessons • 14 hours',
      lessonsLeft: '7 lessons left',
      progress: 0.70,
      totalSegments: 10,
      filledSegments: 7,
      mentor: 'Marcus Vance',
      badgeColor: Color(0xFF3B82F6),
      badgeBg: Color(0xFFDCEEFF),
      icon: Icons.layers_rounded,
      avatars: ['MV', 'DM', 'AM', 'ER'],
      extraCount: 12,
    ),
    ActiveLesson(
      id: 'l3',
      title: 'Applied AI Interface Systems',
      subtitle: '18 lessons • 11 hours',
      lessonsLeft: '9 lessons left',
      progress: 0.50,
      totalSegments: 10,
      filledSegments: 5,
      mentor: 'Elena Rostova',
      badgeColor: Color(0xFFEC4899),
      badgeBg: Color(0xFFF9E2F4),
      icon: Icons.auto_awesome_rounded,
      avatars: ['ER', 'AM', 'SJ'],
      extraCount: 9,
    ),
  ];

  static const List<TimelineSlot> thursdaySchedule = [
    TimelineSlot(
      hour: '9 AM',
      timeRange: '09:15–11:45 AM PST',
      title: 'Intro to Front-End Development',
      mentor: 'Sarah Jenkins',
      room: 'Live Studio A',
      colorType: SlotColorType.mint,
      hasVideoCall: true,
      isLiveNow: true,
    ),
    TimelineSlot(
      hour: '12 PM',
      timeRange: '12:45–03:00 PM PST',
      title: 'Digital Product Creation',
      mentor: 'Marcus Vance',
      room: 'Live Studio B',
      colorType: SlotColorType.sky,
      hasVideoCall: true,
      isLiveNow: false,
    ),
    TimelineSlot(
      hour: '4 PM',
      timeRange: '04:00–05:15 PM PST',
      title: '1:1 Portfolio & Code Review',
      mentor: 'David Miller',
      room: 'Mentor Pod #4',
      colorType: SlotColorType.pink,
      hasVideoCall: true,
      isLiveNow: false,
    ),
    TimelineSlot(
      hour: '6 PM',
      timeRange: '06:00–07:00 PM PST',
      title: 'Peer Study Pod: State & Tokens',
      mentor: 'Elena Rostova',
      room: 'Austin / SF Pod',
      colorType: SlotColorType.amber,
      hasVideoCall: false,
      isLiveNow: false,
    ),
  ];

  static const List<CohortCourse> catalogCourses = [
    CohortCourse(
      id: 'c1',
      title: 'Full-Stack React & TypeScript Cohort',
      category: 'Engineering',
      duration: '8 Weeks',
      priceUsd: 699,
      mentor: 'Sarah Jenkins',
      city: 'San Francisco',
      rating: 4.96,
      seatsLeft: 4,
      accent: Color(0xFF4ADE80),
      pastel: Color(0xFFD8F8B8),
    ),
    CohortCourse(
      id: 'c2',
      title: 'Digital Product Creation & Systems',
      category: 'Design',
      duration: '6 Weeks',
      priceUsd: 549,
      mentor: 'Marcus Vance',
      city: 'New York',
      rating: 4.94,
      seatsLeft: 7,
      accent: Color(0xFF3B82F6),
      pastel: Color(0xFFDCEEFF),
    ),
    CohortCourse(
      id: 'c3',
      title: 'AI Product Engineering Bootcamp',
      category: 'AI & Data',
      duration: '10 Weeks',
      priceUsd: 899,
      mentor: 'Elena Rostova',
      city: 'Seattle',
      rating: 4.91,
      seatsLeft: 3,
      accent: Color(0xFFEC4899),
      pastel: Color(0xFFF9E2F4),
    ),
    CohortCourse(
      id: 'c4',
      title: 'Staff Engineering Leadership Track',
      category: 'Leadership',
      duration: '4 Weeks',
      priceUsd: 449,
      mentor: 'David Miller',
      city: 'Austin',
      rating: 4.90,
      seatsLeft: 9,
      accent: Color(0xFFF59E0B),
      pastel: Color(0xFFFEF3C7),
    ),
  ];
}

class StudentProfile {
  const StudentProfile({
    required this.name,
    required this.initials,
    required this.role,
    required this.city,
    required this.timezone,
    required this.cohort,
    required this.xp,
    required this.streakDays,
    required this.hoursSpent,
    required this.completionRate,
  });

  final String name;
  final String initials;
  final String role;
  final String city;
  final String timezone;
  final String cohort;
  final int xp;
  final int streakDays;
  final String hoursSpent;
  final double completionRate;
}

class MentorInfo {
  const MentorInfo({
    required this.id,
    required this.name,
    required this.initials,
    required this.role,
    required this.company,
    required this.timezone,
    required this.rating,
    required this.sessionsCount,
    required this.hourlyRate,
    required this.accentColor,
    required this.bio,
    required this.tags,
    required this.isOnline,
  });

  final String id;
  final String name;
  final String initials;
  final String role;
  final String company;
  final String timezone;
  final double rating;
  final int sessionsCount;
  final int hourlyRate;
  final Color accentColor;
  final String bio;
  final List<String> tags;
  final bool isOnline;
}

class ActiveLesson {
  const ActiveLesson({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.lessonsLeft,
    required this.progress,
    required this.totalSegments,
    required this.filledSegments,
    required this.mentor,
    required this.badgeColor,
    required this.badgeBg,
    required this.icon,
    required this.avatars,
    required this.extraCount,
  });

  final String id;
  final String title;
  final String subtitle;
  final String lessonsLeft;
  final double progress;
  final int totalSegments;
  final int filledSegments;
  final String mentor;
  final Color badgeColor;
  final Color badgeBg;
  final IconData icon;
  final List<String> avatars;
  final int extraCount;
}

enum SlotColorType { mint, sky, pink, amber }

class TimelineSlot {
  const TimelineSlot({
    required this.hour,
    required this.timeRange,
    required this.title,
    required this.mentor,
    required this.room,
    required this.colorType,
    required this.hasVideoCall,
    required this.isLiveNow,
  });

  final String hour;
  final String timeRange;
  final String title;
  final String mentor;
  final String room;
  final SlotColorType colorType;
  final bool hasVideoCall;
  final bool isLiveNow;
}

class CohortCourse {
  const CohortCourse({
    required this.id,
    required this.title,
    required this.category,
    required this.duration,
    required this.priceUsd,
    required this.mentor,
    required this.city,
    required this.rating,
    required this.seatsLeft,
    required this.accent,
    required this.pastel,
  });

  final String id;
  final String title;
  final String category;
  final String duration;
  final int priceUsd;
  final String mentor;
  final String city;
  final double rating;
  final int seatsLeft;
  final Color accent;
  final Color pastel;
}
