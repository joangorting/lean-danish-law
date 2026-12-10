import DkLaw.Basic

namespace DkLaw.D.A20070072829
open DkLaw

def law : Law :=
  ⟨"A20070072829", "/eli/lta/2007/728", "LBKH",
   "Bekendtgørelse af lov om Kulturministeriets kulturaftaler med kommuner m.v. og om regionernes opgaver på kulturområdet", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node (.node .leaf "3 a" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "3 a", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 9, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 9, stk. 1", "§ 10", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20070072829
