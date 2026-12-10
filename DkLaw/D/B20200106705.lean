import DkLaw.Basic

namespace DkLaw.D.B20200106705
open DkLaw

def law : Law :=
  ⟨"B20200106705", "/eli/lta/2020/1067", "BEKH",
   "Bekendtgørelse om videregivelse af oplysninger om enkeltpersoners helbredsforhold og andre fortrolige oplysninger fra patientjournaler og andre systemer, der supplerer patientjournalen til brug for et", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 4, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "6", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 7", "2", 2⟩, ⟨"§ 7", "11", 2⟩, ⟨"§ 12, stk. 1", "11", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "6", 0⟩, ⟨"§ 12, stk. 3", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200106705
