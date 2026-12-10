import DkLaw.Basic

namespace DkLaw.D.B20250152405
open DkLaw

def law : Law :=
  ⟨"B20250152405", "/eli/lta/2025/1524", "BEKH",
   "Bekendtgørelse om Naturstyrelsens udtagning af arealer til etablering af klima-lavbund-, kvælstofvådområde- og fosforvådområdeprojekter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 7, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 5, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 4, stk. 1", "1", 1⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 4, stk. 1", "4", 5⟩, ⟨"§ 4, stk. 1", "4", 6⟩, ⟨"§ 4, stk. 6", "4", 3⟩, ⟨"§ 4, stk. 6", "4", 4⟩, ⟨"§ 4, stk. 6", "4", 5⟩, ⟨"§ 4, stk. 7", "3", 1⟩, ⟨"§ 5, stk. 1", "6", 0⟩, ⟨"§ 5, stk. 1", "7", 0⟩, ⟨"§ 5, stk. 2", "8", 0⟩, ⟨"§ 5, stk. 2", "6", 0⟩, ⟨"§ 5, stk. 2", "7", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 2", "6", 3⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 11", "6", 0⟩, ⟨"§ 11", "8", 0⟩, ⟨"§ 12, stk. 1", "9", 2⟩, ⟨"§ 12, stk. 1", "4", 1⟩, ⟨"§ 12, stk. 1", "6", 2⟩, ⟨"§ 12, stk. 1", "6", 4⟩, ⟨"§ 12, stk. 1", "8", 3⟩, ⟨"§ 13, stk. 2", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20250152405
