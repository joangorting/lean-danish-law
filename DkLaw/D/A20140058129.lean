import DkLaw.Basic

namespace DkLaw.D.A20140058129
open DkLaw

def law : Law :=
  ⟨"A20140058129", "/eli/lta/2014/581", "LBKH",
   "Bekendtgørelse af lov om sektorforskningsinstitutioner", "Sektorforskningsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 10, []⟩ .leaf) "5" ⟨"active", 3, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 13, stk. 3", "3", 0⟩, ⟨"§ 13, stk. 3", "4", 0⟩, ⟨"§ 13, stk. 3", "5", 1⟩, ⟨"§ 13, stk. 3", "5", 2⟩, ⟨"§ 13, stk. 3", "6", 0⟩, ⟨"§ 13, stk. 3", "8", 2⟩, ⟨"§ 13, stk. 3", "8", 3⟩, ⟨"§ 13, stk. 3", "3", 2⟩, ⟨"§ 13, stk. 5", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20140058129
