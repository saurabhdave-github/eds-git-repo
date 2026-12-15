eds_demo_pillar_preview:
  test.nop:
    - name: Display the sample pillar environment in a harmless state
    - comment: 'Environment: {{ salt["pillar.get"]("git_source_demo:environment", "unset") }}'
