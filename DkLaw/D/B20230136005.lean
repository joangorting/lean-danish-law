import DkLaw.Basic

namespace DkLaw.D.B20230136005
open DkLaw

def law : Law :=
  ⟨"B20230136005", "/eli/lta/2023/1360", "BEKH",
   "Bekendtgørelse om forbud mod import, salg og anvendelse af PFAS-holdigt brandslukningsskumkoncentrat på brandøvelsespladser", "",
   (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "6", 2⟩, ⟨"§ 4, stk. 2", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5, stk. 1", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230136005
