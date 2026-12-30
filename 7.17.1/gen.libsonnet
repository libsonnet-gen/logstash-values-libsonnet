{
  ingress: {
    // Helpers to construct a single item of `hosts`.
    hosts: {
      // Transforms each element using the function f.
      mapPaths(f): { paths: std.map(f, super.paths) },
      // Helpers to construct a single item of `paths`.
      paths: {
        withPath(path): { path: path },
        withServicePort(servicePort): { servicePort: servicePort },
      },
      // Default: `"logstash-example.local"`
      withHost(host): { host: host },
      withPaths(paths): { paths: if std.isArray(v=paths) then paths else [paths] },
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { paths+: if std.isArray(v=paths) then paths else [paths] },
    },
    // Transforms each element using the function f.
    mapHosts(f): { ingress+: { hosts: std.map(f, super.hosts) } },
    // Transforms each element using the function f.
    mapTls(f): { ingress+: { tls: std.map(f, super.tls) } },
    withAnnotations(annotations): { ingress+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { ingress+: { annotations+: annotations } },
    // Default: `"nginx"`
    withClassName(className): { ingress+: { className: className } },
    // Default: `false`
    withEnabled(enabled): { ingress+: { enabled: enabled } },
    withHosts(hosts): { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } },
    // **Note:** This function appends passed data to existing values
    withHostsMixin(hosts): { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } },
    // Default: `"ImplementationSpecific"`
    withPathtype(pathtype): { ingress+: { pathtype: pathtype } },
    withTls(tls): { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } },
    // **Note:** This function appends passed data to existing values
    withTlsMixin(tls): { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } },
  },
  livenessProbe: {
    httpGet: {
      // Default: `"/"`
      withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
      // Default: `"http"`
      withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    // Default: `300`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // Transforms each element using the function f.
  mapEnvFrom(f): { envFrom: std.map(f, super.envFrom) },
  // Transforms each element using the function f.
  mapExtraContainers(f): { extraContainers: std.map(f, super.extraContainers) },
  // Transforms each element using the function f.
  mapExtraEnvs(f): { extraEnvs: std.map(f, super.extraEnvs) },
  // Transforms each element using the function f.
  mapExtraInitContainers(f): { extraInitContainers: std.map(f, super.extraInitContainers) },
  // Transforms each element using the function f.
  mapExtraPorts(f): { extraPorts: std.map(f, super.extraPorts) },
  // Transforms each element using the function f.
  mapExtraVolumeMounts(f): { extraVolumeMounts: std.map(f, super.extraVolumeMounts) },
  // Transforms each element using the function f.
  mapExtraVolumes(f): { extraVolumes: std.map(f, super.extraVolumes) },
  // Transforms each element using the function f.
  mapHostAliases(f): { hostAliases: std.map(f, super.hostAliases) },
  // Transforms each element using the function f.
  mapImagePullSecrets(f): { imagePullSecrets: std.map(f, super.imagePullSecrets) },
  // Transforms each element using the function f.
  mapSecretMounts(f): { secretMounts: std.map(f, super.secretMounts) },
  // Transforms each element using the function f.
  mapSecrets(f): { secrets: std.map(f, super.secrets) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  persistence: {
    withAnnotations(annotations): { persistence+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { persistence+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { persistence+: { enabled: enabled } },
  },
  podSecurityContext: {
    // Default: `1000`
    withFsGroup(fsGroup): { podSecurityContext+: { fsGroup: fsGroup } },
    // Default: `1000`
    withRunAsUser(runAsUser): { podSecurityContext+: { runAsUser: runAsUser } },
  },
  podSecurityPolicy: {
    spec: {
      fsGroup: {
        // Default: `"RunAsAny"`
        withRule(rule): { podSecurityPolicy+: { spec+: { fsGroup+: { rule: rule } } } },
      },
      // Transforms each element using the function f.
      mapVolumes(f): { podSecurityPolicy+: { spec+: { volumes: std.map(f, super.volumes) } } },
      runAsUser: {
        // Default: `"RunAsAny"`
        withRule(rule): { podSecurityPolicy+: { spec+: { runAsUser+: { rule: rule } } } },
      },
      seLinux: {
        // Default: `"RunAsAny"`
        withRule(rule): { podSecurityPolicy+: { spec+: { seLinux+: { rule: rule } } } },
      },
      supplementalGroups: {
        // Default: `"RunAsAny"`
        withRule(rule): { podSecurityPolicy+: { spec+: { supplementalGroups+: { rule: rule } } } },
      },
      withFsGroup(fsGroup): { podSecurityPolicy+: { spec+: { fsGroup: fsGroup } } },
      // **Note:** This function merges passed data with existing values
      withFsGroupMixin(fsGroup): { podSecurityPolicy+: { spec+: { fsGroup+: fsGroup } } },
      // Default: `false`
      withPrivileged(privileged): { podSecurityPolicy+: { spec+: { privileged: privileged } } },
      withRunAsUser(runAsUser): { podSecurityPolicy+: { spec+: { runAsUser: runAsUser } } },
      // **Note:** This function merges passed data with existing values
      withRunAsUserMixin(runAsUser): { podSecurityPolicy+: { spec+: { runAsUser+: runAsUser } } },
      withSeLinux(seLinux): { podSecurityPolicy+: { spec+: { seLinux: seLinux } } },
      // **Note:** This function merges passed data with existing values
      withSeLinuxMixin(seLinux): { podSecurityPolicy+: { spec+: { seLinux+: seLinux } } },
      withSupplementalGroups(supplementalGroups): { podSecurityPolicy+: { spec+: { supplementalGroups: supplementalGroups } } },
      // **Note:** This function merges passed data with existing values
      withSupplementalGroupsMixin(supplementalGroups): { podSecurityPolicy+: { spec+: { supplementalGroups+: supplementalGroups } } },
      withVolumes(volumes): { podSecurityPolicy+: { spec+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } } },
      // **Note:** This function appends passed data to existing values
      withVolumesMixin(volumes): { podSecurityPolicy+: { spec+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } } },
    },
    // Default: `false`
    withCreate(create): { podSecurityPolicy+: { create: create } },
    // Default: `""`
    withName(name): { podSecurityPolicy+: { name: name } },
    withSpec(spec): { podSecurityPolicy+: { spec: spec } },
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { podSecurityPolicy+: { spec+: spec } },
  },
  rbac: {
    withAnnotations(annotations): { rbac+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { rbac+: { annotations+: annotations } },
    // Default: `false`
    withCreate(create): { rbac+: { create: create } },
    withServiceAccountAnnotations(serviceAccountAnnotations): { rbac+: { serviceAccountAnnotations: serviceAccountAnnotations } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountAnnotationsMixin(serviceAccountAnnotations): { rbac+: { serviceAccountAnnotations+: serviceAccountAnnotations } },
    // Default: `""`
    withServiceAccountName(serviceAccountName): { rbac+: { serviceAccountName: serviceAccountName } },
  },
  readinessProbe: {
    httpGet: {
      // Default: `"/"`
      withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
      // Default: `"http"`
      withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    // Default: `60`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Default: `3`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  resources: {
    limits: {
      // Default: `"1000m"`
      withCpu(cpu): { resources+: { limits+: { cpu: cpu } } },
      // Default: `"1536Mi"`
      withMemory(memory): { resources+: { limits+: { memory: memory } } },
    },
    requests: {
      // Default: `"100m"`
      withCpu(cpu): { resources+: { requests+: { cpu: cpu } } },
      // Default: `"1536Mi"`
      withMemory(memory): { resources+: { requests+: { memory: memory } } },
    },
    withLimits(limits): { resources+: { limits: limits } },
    // **Note:** This function merges passed data with existing values
    withLimitsMixin(limits): { resources+: { limits+: limits } },
    withRequests(requests): { resources+: { requests: requests } },
    // **Note:** This function merges passed data with existing values
    withRequestsMixin(requests): { resources+: { requests+: requests } },
  },
  securityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { securityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { securityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { securityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    withCapabilities(capabilities): { securityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { securityContext+: { capabilities+: capabilities } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { securityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `1000`
    withRunAsUser(runAsUser): { securityContext+: { runAsUser: runAsUser } },
  },
  volumeClaimTemplate: {
    // Transforms each element using the function f.
    mapAccessModes(f): { volumeClaimTemplate+: { accessModes: std.map(f, super.accessModes) } },
    resources: {
      requests: {
        // Default: `"1Gi"`
        withStorage(storage): { volumeClaimTemplate+: { resources+: { requests+: { storage: storage } } } },
      },
      withRequests(requests): { volumeClaimTemplate+: { resources+: { requests: requests } } },
      // **Note:** This function merges passed data with existing values
      withRequestsMixin(requests): { volumeClaimTemplate+: { resources+: { requests+: requests } } },
    },
    withAccessModes(accessModes): { volumeClaimTemplate+: { accessModes: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    // **Note:** This function appends passed data to existing values
    withAccessModesMixin(accessModes): { volumeClaimTemplate+: { accessModes+: if std.isArray(v=accessModes) then accessModes else [accessModes] } },
    withResources(resources): { volumeClaimTemplate+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { volumeClaimTemplate+: { resources+: resources } },
  },
  // Hard means that by default pods will only be scheduled if there are enough nodes for them and that they will never end up on the same node. Setting this to soft will do this "best effort"
  //
  // Default: `"hard"`
  withAntiAffinity(antiAffinity): { antiAffinity: antiAffinity },
  // By default this will make sure two pods don't end up on the same node Changing this to a region would allow you to spread pods across regions
  //
  // Default: `"kubernetes.io/hostname"`
  withAntiAffinityTopologyKey(antiAffinityTopologyKey): { antiAffinityTopologyKey: antiAffinityTopologyKey },
  // Allows you to load environment variables from kubernetes secret or config map
  withEnvFrom(envFrom): { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] },
  // Allows you to load environment variables from kubernetes secret or config map
  //
  // **Note:** This function appends passed data to existing values
  withEnvFromMixin(envFrom): { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] },
  withExtraContainers(extraContainers): { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraContainersMixin(extraContainers): { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] },
  // Extra environment variables to append to this nodeGroup This will be appended to the current 'env:' key. You can use any of the kubernetes env syntax here
  withExtraEnvs(extraEnvs): { extraEnvs: if std.isArray(v=extraEnvs) then extraEnvs else [extraEnvs] },
  // Extra environment variables to append to this nodeGroup This will be appended to the current 'env:' key. You can use any of the kubernetes env syntax here
  //
  // **Note:** This function appends passed data to existing values
  withExtraEnvsMixin(extraEnvs): { extraEnvs+: if std.isArray(v=extraEnvs) then extraEnvs else [extraEnvs] },
  withExtraInitContainers(extraInitContainers): { extraInitContainers: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // **Note:** This function appends passed data to existing values
  withExtraInitContainersMixin(extraInitContainers): { extraInitContainers+: if std.isArray(v=extraInitContainers) then extraInitContainers else [extraInitContainers] },
  // Custom ports to add to logstash
  withExtraPorts(extraPorts): { extraPorts: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] },
  // Custom ports to add to logstash
  //
  // **Note:** This function appends passed data to existing values
  withExtraPortsMixin(extraPorts): { extraPorts+: if std.isArray(v=extraPorts) then extraPorts else [extraPorts] },
  withExtraVolumeMounts(extraVolumeMounts): { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumeMountsMixin(extraVolumeMounts): { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] },
  withExtraVolumes(extraVolumes): { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // **Note:** This function appends passed data to existing values
  withExtraVolumesMixin(extraVolumes): { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] },
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withHostAliases(hostAliases): { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // **Note:** This function appends passed data to existing values
  withHostAliasesMixin(hostAliases): { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] },
  // Default: `9600`
  withHttpPort(httpPort): { httpPort: httpPort },
  // Default: `"docker.elastic.co/logstash/logstash"`
  withImage(image): { image: image },
  // Default: `"IfNotPresent"`
  withImagePullPolicy(imagePullPolicy): { imagePullPolicy: imagePullPolicy },
  withImagePullSecrets(imagePullSecrets): { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // **Note:** This function appends passed data to existing values
  withImagePullSecretsMixin(imagePullSecrets): { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] },
  // Default: `"7.17.1"`
  withImageTag(imageTag): { imageTag: imageTag },
  withIngress(ingress): { ingress: ingress },
  // **Note:** This function merges passed data with existing values
  withIngressMixin(ingress): { ingress+: ingress },
  // additionals labels
  withLabels(labels): { labels: labels },
  // additionals labels
  //
  // **Note:** This function merges passed data with existing values
  withLabelsMixin(labels): { labels+: labels },
  withLifecycle(lifecycle): { lifecycle: lifecycle },
  // **Note:** This function merges passed data with existing values
  withLifecycleMixin(lifecycle): { lifecycle+: lifecycle },
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  // Note that when overriding logstash.yml, `http.host: 0.0.0.0` should always be included to make default probes work.
  withLogstashConfig(logstashConfig): { logstashConfig: logstashConfig },
  // Note that when overriding logstash.yml, `http.host: 0.0.0.0` should always be included to make default probes work.
  //
  // **Note:** This function merges passed data with existing values
  withLogstashConfigMixin(logstashConfig): { logstashConfig+: logstashConfig },
  // Default: `"-Xmx1g -Xms1g"`
  withLogstashJavaOpts(logstashJavaOpts): { logstashJavaOpts: logstashJavaOpts },
  withLogstashPattern(logstashPattern): { logstashPattern: logstashPattern },
  // Allows you to add any pattern files in your custom pattern dir
  //
  // Default: `"/usr/share/logstash/patterns/"`
  withLogstashPatternDir(logstashPatternDir): { logstashPatternDir: logstashPatternDir },
  // **Note:** This function merges passed data with existing values
  withLogstashPatternMixin(logstashPattern): { logstashPattern+: logstashPattern },
  // Allows you to add any pipeline files in /usr/share/logstash/pipeline/ ***warn*** there is a hardcoded logstash.conf in the image, override it first
  withLogstashPipeline(logstashPipeline): { logstashPipeline: logstashPipeline },
  // Allows you to add any pipeline files in /usr/share/logstash/pipeline/ ***warn*** there is a hardcoded logstash.conf in the image, override it first
  //
  // **Note:** This function merges passed data with existing values
  withLogstashPipelineMixin(logstashPipeline): { logstashPipeline+: logstashPipeline },
  // This is the max unavailable setting for the pod disruption budget The default value of 1 will make sure that kubernetes won't allow more than 1 of your pods to be unavailable during maintenance
  //
  // Default: `1`
  withMaxUnavailable(maxUnavailable): { maxUnavailable: maxUnavailable },
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // This is the node affinity settings as defined in https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#node-affinity
  withNodeAffinity(nodeAffinity): { nodeAffinity: nodeAffinity },
  // This is the node affinity settings as defined in https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#node-affinity
  //
  // **Note:** This function merges passed data with existing values
  withNodeAffinityMixin(nodeAffinity): { nodeAffinity+: nodeAffinity },
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  withPersistence(persistence): { persistence: persistence },
  // **Note:** This function merges passed data with existing values
  withPersistenceMixin(persistence): { persistence+: persistence },
  // This is inter-pod affinity settings as defined in https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#inter-pod-affinity-and-anti-affinity
  withPodAffinity(podAffinity): { podAffinity: podAffinity },
  // This is inter-pod affinity settings as defined in https://kubernetes.io/docs/concepts/scheduling-eviction/assign-pod-node/#inter-pod-affinity-and-anti-affinity
  //
  // **Note:** This function merges passed data with existing values
  withPodAffinityMixin(podAffinity): { podAffinity+: podAffinity },
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // The default is to deploy all pods serially. By setting this to parallel all pods are started at the same time when bootstrapping the cluster
  //
  // Default: `"Parallel"`
  withPodManagementPolicy(podManagementPolicy): { podManagementPolicy: podManagementPolicy },
  withPodSecurityContext(podSecurityContext): { podSecurityContext: podSecurityContext },
  // **Note:** This function merges passed data with existing values
  withPodSecurityContextMixin(podSecurityContext): { podSecurityContext+: podSecurityContext },
  withPodSecurityPolicy(podSecurityPolicy): { podSecurityPolicy: podSecurityPolicy },
  // **Note:** This function merges passed data with existing values
  withPodSecurityPolicyMixin(podSecurityPolicy): { podSecurityPolicy+: podSecurityPolicy },
  // This is the PriorityClass settings as defined in https://kubernetes.io/docs/concepts/configuration/pod-priority-preemption/#priorityclass
  //
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  withRbac(rbac): { rbac: rbac },
  // **Note:** This function merges passed data with existing values
  withRbacMixin(rbac): { rbac+: rbac },
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Default: `1`
  withReplicas(replicas): { replicas: replicas },
  withResources(resources): { resources: resources },
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // Default: `""`
  withSchedulerName(schedulerName): { schedulerName: schedulerName },
  // A list of secrets and their paths to mount inside the pod
  withSecretMounts(secretMounts): { secretMounts: if std.isArray(v=secretMounts) then secretMounts else [secretMounts] },
  // A list of secrets and their paths to mount inside the pod
  //
  // **Note:** This function appends passed data to existing values
  withSecretMountsMixin(secretMounts): { secretMounts+: if std.isArray(v=secretMounts) then secretMounts else [secretMounts] },
  // Add sensitive data to k8s secrets
  withSecrets(secrets): { secrets: if std.isArray(v=secrets) then secrets else [secrets] },
  // Add sensitive data to k8s secrets
  //
  // **Note:** This function appends passed data to existing values
  withSecretsMixin(secrets): { secrets+: if std.isArray(v=secrets) then secrets else [secrets] },
  withSecurityContext(securityContext): { securityContext: securityContext },
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withService(service): { service: service },
  // **Note:** This function merges passed data with existing values
  withServiceMixin(service): { service+: service },
  // How long to wait for logstash to stop gracefully
  //
  // Default: `120`
  withTerminationGracePeriod(terminationGracePeriod): { terminationGracePeriod: terminationGracePeriod },
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Default: `"RollingUpdate"`
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  withVolumeClaimTemplate(volumeClaimTemplate): { volumeClaimTemplate: volumeClaimTemplate },
  // **Note:** This function merges passed data with existing values
  withVolumeClaimTemplateMixin(volumeClaimTemplate): { volumeClaimTemplate+: volumeClaimTemplate },
}
