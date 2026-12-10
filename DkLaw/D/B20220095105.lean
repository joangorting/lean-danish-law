import DkLaw.Basic

namespace DkLaw.D.B20220095105
open DkLaw

def law : Law :=
  ⟨"B20220095105", "/eli/lta/2022/951", "BEKH",
   "Bekendtgørelse om anmeldelse af tariffer, omkostningsfordelinger og andre betingelser for levering af fjernvarme samt varmeproduktionsomkostninger til brug for fastsættelse af prisloft m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 8, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 6, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 3", "6", 2⟩, ⟨"§ 3, stk. 3", "6", 3⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "6", 1⟩, ⟨"§ 4, stk. 5", "3", 0⟩, ⟨"§ 5", "3", 1⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 6, stk. 2", "1", 0⟩, ⟨"§ 6, stk. 3", "1", 0⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 6, stk. 4", "6", 3⟩, ⟨"§ 6, stk. 5", "1", 0⟩, ⟨"§ 6, stk. 5", "6", 1⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 2⟩, ⟨"§ 6, stk. 6", "6", 3⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 7", "6", 1⟩, ⟨"§ 6, stk. 7", "6", 2⟩, ⟨"§ 6, stk. 7", "6", 3⟩, ⟨"§ 7, stk. 1", "6", 1⟩, ⟨"§ 7, stk. 1", "6", 2⟩, ⟨"§ 7, stk. 1", "6", 3⟩, ⟨"§ 8, stk. 1", "1", 0⟩, ⟨"§ 8, stk. 3", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 5", "8", 3⟩, ⟨"§ 8, stk. 6", "4", 1⟩, ⟨"§ 8, stk. 6", "4", 2⟩, ⟨"§ 8, stk. 6", "4", 3⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 10", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220095105
