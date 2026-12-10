import DkLaw.Basic

namespace DkLaw.D.B20250161205
open DkLaw

def law : Law :=
  ⟨"B20250161205", "/eli/lta/2025/1612", "BEKH",
   "Bekendtgørelse om indbetaling og tilbagebetaling af gebyrer for at indgive ansøgninger og klager på studie- og erhvervsområdet m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 5, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 16, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "5", 2⟩, ⟨"§ 1", "5", 3⟩, ⟨"§ 1", "5", 4⟩, ⟨"§ 1", "5", 5⟩, ⟨"§ 1", "5", 13⟩, ⟨"§ 2", "5", 2⟩, ⟨"§ 2", "5", 3⟩, ⟨"§ 2", "5", 4⟩, ⟨"§ 2", "5", 5⟩, ⟨"§ 3", "5", 2⟩, ⟨"§ 3", "5", 3⟩, ⟨"§ 3", "5", 4⟩, ⟨"§ 3", "5", 5⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 6", "5", 2⟩, ⟨"§ 5, stk. 6", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 4⟩, ⟨"§ 5, stk. 6", "5", 5⟩, ⟨"§ 5, stk. 7", "5", 1⟩, ⟨"§ 5, stk. 7", "5", 2⟩, ⟨"§ 5, stk. 7", "5", 3⟩, ⟨"§ 5, stk. 7", "5", 4⟩, ⟨"§ 5, stk. 7", "5", 5⟩, ⟨"§ 5, stk. 8", "5", 1⟩, ⟨"§ 5, stk. 8", "5", 2⟩, ⟨"§ 5, stk. 8", "5", 3⟩, ⟨"§ 5, stk. 8", "5", 4⟩, ⟨"§ 5, stk. 8", "5", 5⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 7, stk. 1", "5", 2⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8", "5", 2⟩, ⟨"§ 8", "5", 3⟩, ⟨"§ 8", "5", 4⟩, ⟨"§ 8", "5", 5⟩, ⟨"§ 8", "5", 13⟩, ⟨"§ 9", "5", 2⟩, ⟨"§ 9", "5", 3⟩, ⟨"§ 9", "5", 4⟩, ⟨"§ 9", "5", 5⟩, ⟨"§ 9", "5", 13⟩, ⟨"§ 10", "5", 2⟩, ⟨"§ 10", "5", 3⟩, ⟨"§ 10", "5", 4⟩, ⟨"§ 10", "5", 5⟩, ⟨"§ 10", "5", 13⟩, ⟨"§ 14", "7", 0⟩, ⟨"§ 14", "13", 0⟩, ⟨"§ 15, stk. 4", "5", 2⟩, ⟨"§ 15, stk. 5", "5", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250161205
