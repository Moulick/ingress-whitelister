[
  {
    apiVersion: 'apiextensions.k8s.io/v1',
    kind: 'CustomResourceDefinition',
    metadata: {
      annotations: {
        'controller-gen.kubebuilder.io/version': 'v0.23.0',
      },
      name: 'ipwhitelistconfigs.ingress.security.moulick',
    },
    spec: {
      group: 'ingress.security.moulick',
      names: {
        kind: 'IPWhitelistConfig',
        listKind: 'IPWhitelistConfigList',
        plural: 'ipwhitelistconfigs',
        singular: 'ipwhitelistconfig',
      },
      scope: 'Cluster',
      versions: [
        {
          name: 'v1beta1',
          schema: {
            openAPIV3Schema: {
              description: 'IPWhitelistConfig is the Schema for the ipwhitelistconfigs API',
              properties: {
                apiVersion: {
                  description: 'APIVersion defines the versioned schema of this representation of an object.\nServers should convert recognized schemas to the latest internal value, and\nmay reject unrecognized values.\nMore info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#resources',
                  type: 'string',
                },
                kind: {
                  description: 'Kind is a string value representing the REST resource this object represents.\nServers may infer this from the endpoint the client submits requests to.\nCannot be updated.\nIn CamelCase.\nMore info: https://git.k8s.io/community/contributors/devel/sig-architecture/api-conventions.md#types-kinds',
                  type: 'string',
                },
                metadata: {
                  type: 'object',
                },
                spec: {
                  description: 'IPWhitelistConfigSpec defines the desired state of IPWhitelistConfig',
                  properties: {
                    ipGroups: {
                      items: {
                        description: 'IPGroup is a group of IPs with a set expiration time',
                        properties: {
                          cidrs: {
                            items: {
                              type: 'string',
                            },
                            type: 'array',
                          },
                          expires: {
                            format: 'date-time',
                            type: 'string',
                          },
                          name: {
                            type: 'string',
                          },
                        },
                        required: [
                          'expires',
                          'name',
                        ],
                        type: 'object',
                      },
                      type: 'array',
                      'x-kubernetes-list-map-keys': [
                        'name',
                      ],
                      'x-kubernetes-list-type': 'map',
                    },
                    providers: {
                      items: {
                        properties: {
                          akamai: {
                            properties: {
                              accessTokenSecretRef: {
                                properties: {
                                  key: {
                                    type: 'string',
                                  },
                                  secret: {
                                    description: 'SecretReference represents a Secret Reference. It has enough information to retrieve secret\nin any namespace',
                                    properties: {
                                      name: {
                                        description: 'name is unique within a namespace to reference a secret resource.',
                                        type: 'string',
                                      },
                                      namespace: {
                                        description: 'namespace defines the space within which the secret name must be unique.',
                                        type: 'string',
                                      },
                                    },
                                    type: 'object',
                                    'x-kubernetes-map-type': 'atomic',
                                  },
                                },
                                required: [
                                  'key',
                                  'secret',
                                ],
                                type: 'object',
                              },
                              clientSecretSecretRef: {
                                properties: {
                                  key: {
                                    type: 'string',
                                  },
                                  secret: {
                                    description: 'SecretReference represents a Secret Reference. It has enough information to retrieve secret\nin any namespace',
                                    properties: {
                                      name: {
                                        description: 'name is unique within a namespace to reference a secret resource.',
                                        type: 'string',
                                      },
                                      namespace: {
                                        description: 'namespace defines the space within which the secret name must be unique.',
                                        type: 'string',
                                      },
                                    },
                                    type: 'object',
                                    'x-kubernetes-map-type': 'atomic',
                                  },
                                },
                                required: [
                                  'key',
                                  'secret',
                                ],
                                type: 'object',
                              },
                              clientTokenSecretRef: {
                                properties: {
                                  key: {
                                    type: 'string',
                                  },
                                  secret: {
                                    description: 'SecretReference represents a Secret Reference. It has enough information to retrieve secret\nin any namespace',
                                    properties: {
                                      name: {
                                        description: 'name is unique within a namespace to reference a secret resource.',
                                        type: 'string',
                                      },
                                      namespace: {
                                        description: 'namespace defines the space within which the secret name must be unique.',
                                        type: 'string',
                                      },
                                    },
                                    type: 'object',
                                    'x-kubernetes-map-type': 'atomic',
                                  },
                                },
                                required: [
                                  'key',
                                  'secret',
                                ],
                                type: 'object',
                              },
                              mapId: {
                                anyOf: [
                                  {
                                    type: 'integer',
                                  },
                                  {
                                    type: 'string',
                                  },
                                ],
                                'x-kubernetes-int-or-string': true,
                              },
                              serviceConsumerDomainRef: {
                                properties: {
                                  key: {
                                    type: 'string',
                                  },
                                  secret: {
                                    description: 'SecretReference represents a Secret Reference. It has enough information to retrieve secret\nin any namespace',
                                    properties: {
                                      name: {
                                        description: 'name is unique within a namespace to reference a secret resource.',
                                        type: 'string',
                                      },
                                      namespace: {
                                        description: 'namespace defines the space within which the secret name must be unique.',
                                        type: 'string',
                                      },
                                    },
                                    type: 'object',
                                    'x-kubernetes-map-type': 'atomic',
                                  },
                                },
                                required: [
                                  'key',
                                  'secret',
                                ],
                                type: 'object',
                              },
                            },
                            type: 'object',
                          },
                          cloudflare: {
                            properties: {
                              jsonApi: {
                                default: 'https://api.cloudflare.com/client/v4/ips',
                                description: 'JsonApi is the URL of cloudflare to query for the list of IPs',
                                type: 'string',
                              },
                            },
                            required: [
                              'jsonApi',
                            ],
                            type: 'object',
                          },
                          fastly: {
                            properties: {
                              jsonApi: {
                                type: 'string',
                              },
                            },
                            required: [
                              'jsonApi',
                            ],
                            type: 'object',
                          },
                          github: {
                            description: 'GithubProvider is a provider for the GitHub meta API',
                            properties: {
                              apiVersion: {
                                default: '2022-11-28',
                                type: 'string',
                              },
                              jsonApi: {
                                default: 'https://api.github.com/meta',
                                type: 'string',
                              },
                              services: {
                                description: 'Services are names of sections with IP addresses in the api.github.com/meta like "hooks", "web", "api", "actions" etc',
                                items: {
                                  type: 'string',
                                },
                                type: 'array',
                              },
                            },
                            required: [
                              'services',
                            ],
                            type: 'object',
                          },
                          name: {
                            type: 'string',
                          },
                          type: {
                            enum: [
                              'akamai',
                              'cloudflare',
                              'fastly',
                              'github',
                            ],
                            type: 'string',
                          },
                        },
                        required: [
                          'name',
                          'type',
                        ],
                        type: 'object',
                      },
                      type: 'array',
                      'x-kubernetes-list-map-keys': [
                        'name',
                      ],
                      'x-kubernetes-list-type': 'map',
                    },
                    rules: {
                      items: {
                        description: 'Rule is mapping of an IPGroup to a set of labels',
                        properties: {
                          ipGroupSelector: {
                            items: {
                              type: 'string',
                            },
                            type: 'array',
                          },
                          name: {
                            type: 'string',
                          },
                          providerSelector: {
                            items: {
                              properties: {
                                name: {
                                  type: 'string',
                                },
                              },
                              required: [
                                'name',
                              ],
                              type: 'object',
                            },
                            type: 'array',
                            'x-kubernetes-list-map-keys': [
                              'name',
                            ],
                            'x-kubernetes-list-type': 'map',
                          },
                          selector: {
                            description: 'A label selector is a label query over a set of resources. The result of matchLabels and\nmatchExpressions are ANDed. An empty label selector matches all objects. A null\nlabel selector matches no objects.',
                            properties: {
                              matchExpressions: {
                                description: 'matchExpressions is a list of label selector requirements. The requirements are ANDed.',
                                items: {
                                  description: 'A label selector requirement is a selector that contains values, a key, and an operator that\nrelates the key and values.',
                                  properties: {
                                    key: {
                                      description: 'key is the label key that the selector applies to.',
                                      type: 'string',
                                    },
                                    operator: {
                                      description: "operator represents a key's relationship to a set of values.\nValid operators are In, NotIn, Exists and DoesNotExist.",
                                      type: 'string',
                                    },
                                    values: {
                                      description: 'values is an array of string values. If the operator is In or NotIn,\nthe values array must be non-empty. If the operator is Exists or DoesNotExist,\nthe values array must be empty. This array is replaced during a strategic\nmerge patch.',
                                      items: {
                                        type: 'string',
                                      },
                                      type: 'array',
                                      'x-kubernetes-list-type': 'atomic',
                                    },
                                  },
                                  required: [
                                    'key',
                                    'operator',
                                  ],
                                  type: 'object',
                                },
                                type: 'array',
                                'x-kubernetes-list-type': 'atomic',
                              },
                              matchLabels: {
                                additionalProperties: {
                                  type: 'string',
                                },
                                description: 'matchLabels is a map of {key,value} pairs. A single {key,value} in the matchLabels\nmap is equivalent to an element of matchExpressions, whose key field is "key", the\noperator is "In", and the values array contains only "value". The requirements are ANDed.',
                                type: 'object',
                              },
                            },
                            type: 'object',
                            'x-kubernetes-map-type': 'atomic',
                          },
                        },
                        required: [
                          'name',
                          'selector',
                        ],
                        type: 'object',
                      },
                      type: 'array',
                    },
                    whitelistAnnotation: {
                      type: 'string',
                    },
                  },
                  required: [
                    'rules',
                    'whitelistAnnotation',
                  ],
                  type: 'object',
                },
              },
              type: 'object',
            },
          },
          served: true,
          storage: true,
        },
      ],
    },
  },
]
