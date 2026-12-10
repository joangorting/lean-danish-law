import DkLaw.Basic

namespace DkLaw.D.B20190092305
open DkLaw

def law : Law :=
  ⟨"B20190092305", "/eli/lta/2019/923", "BEKH",
   "Bekendtgørelse om planlægning for og tilladelse til opstilling af vindmøller", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 8, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 4, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 5, stk. 4", "35", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 4", "§ 35", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190092305
