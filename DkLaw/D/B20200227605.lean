import DkLaw.Basic

namespace DkLaw.D.B20200227605
open DkLaw

def law : Law :=
  ⟨"B20200227605", "/eli/lta/2020/2276", "BEKH",
   "Bekendtgørelse om fastsættelse af serviceniveau m.v. for håndtering af tag- og overfladevand", "Serviceniveaubekendtgørelsen",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 5, []⟩ (.node .leaf "3" ⟨"active", 6, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "4", 0⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 4, stk. 7", "4", 6⟩, ⟨"§ 5, stk. 2", "5", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200227605
