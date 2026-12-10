import DkLaw.Basic

namespace DkLaw.D.B20220112505
open DkLaw

def law : Law :=
  ⟨"B20220112505", "/eli/lta/2022/1125", "BEKH",
   "Bekendtgørelse om karakterskala ved uddannelser på Uddannelses- og Forskningsministeriets område", "Karakterskalabekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 11, stk. 2", "17", 2⟩, ⟨"§ 11, stk. 2", "17", 3⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11, stk. 2", "§ 17", "missing_para"⟩, ⟨"§ 11, stk. 2", "§ 17", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220112505
