import DkLaw.Basic

namespace DkLaw.D.B20260088005
open DkLaw

def law : Law :=
  ⟨"B20260088005", "/eli/lta/2026/880", "BEKH",
   "Bekendtgørelse om gennemførelse af bygge- og anlægsprojekt vedrørende ny bebyggelse på Flyvestation Skalstrup i forbindelse med etablering af jordbaseret luftforsvar", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 1, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 2", "1", 0⟩, ⟨"§ 3", "1", 0⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "6 a", 2⟩, ⟨"§ 6", "7", 2⟩, ⟨"§ 7", "1", 0⟩, ⟨"§ 8", "1", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 10, stk. 1", "1", 0⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 10, stk. 3", "1", 0⟩, ⟨"§ 10, stk. 4", "10", 1⟩, ⟨"§ 10, stk. 4", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 2", "1", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6", "§ 6 a", "missing_para"⟩, ⟨"§ 6", "§ 7, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260088005
