import DkLaw.Basic

namespace DkLaw.D.B20230174505
open DkLaw

def law : Law :=
  ⟨"B20230174505", "/eli/lta/2023/1745", "BEKH",
   "Bekendtgørelse om Danmarks Eksport- og Investeringsfonds grønne projekt- og markedsmodningsfacilitet", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ (.node .leaf "7" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 4, stk. 1", "8", 0⟩, ⟨"§ 4, stk. 1", "2", 2⟩, ⟨"§ 4, stk. 2", "2", 2⟩, ⟨"§ 4, stk. 2", "4", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 8", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230174505
