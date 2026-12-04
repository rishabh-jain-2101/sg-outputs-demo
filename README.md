# sg-outputs-demo

Outputs-only Terraform for testing how StackGuardian shows workflow outputs and state.

`main.tf` declares no providers and no resources, so applying it creates nothing and costs nothing. The apply still writes a state file with these outputs:

- strings, including long ones
- a number and a boolean
- lists
- a map and a nested object
- two sensitive outputs, a string and a map

Every value is fake.
