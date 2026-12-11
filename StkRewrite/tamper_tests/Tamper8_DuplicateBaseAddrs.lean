import StkRewrite.Core

open StkRewrite

-- TAMPER: duplicate pre-bill address (2976, 3) in baseAddrs
def dupBase : List Addr := [(2976, 1), (2976, 2), (2976, 3), (2976, 3)]

def dupState : AddressState :=
  applyOps dupBase []

-- MUST FAIL: postAddressSpaceValid enforces listNodup st.baseAddrs
theorem tamper_duplicate_base_addrs :
    postAddressSpaceValid dupState = true := by
  decide
