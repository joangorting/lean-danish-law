import DkLaw.Basic

namespace DkLaw.D.B20230129105
open DkLaw

def law : Law :=
  ⟨"B20230129105", "/eli/lta/2023/1291", "BEKH",
   "Bekendtgørelse om Mycobacterium tuberculosis-kompleks (M. bovis, M. caprae, M. tuberculosis) hos modtagelige arter, bortset fra kvæg, bison og bøfler", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "6", 1⟩, ⟨"§ 10, stk. 1", "6", 2⟩, ⟨"§ 10, stk. 1", "6", 3⟩, ⟨"§ 10, stk. 1", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230129105
