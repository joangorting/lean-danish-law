import DkLaw.Basic

namespace DkLaw.D.B20240131605
open DkLaw

def law : Law :=
  ⟨"B20240131605", "/eli/lta/2024/1316", "BEKH",
   "Bekendtgørelse om tekniske krav til og godkendelse af identifikationsmidler til kvæg, svin, får, geder, heste, hjorte, kameler, fritter og fugle af papegøjefamilien", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 7, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "4", 2⟩, ⟨"§ 5, stk. 1", "4", 1⟩, ⟨"§ 5, stk. 5", "4", 1⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "6", 2⟩, ⟨"§ 6, stk. 7", "4", 1⟩, ⟨"§ 6, stk. 7", "6", 1⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "4", 1⟩, ⟨"§ 7, stk. 3", "5", 0⟩, ⟨"§ 7, stk. 3", "6", 1⟩, ⟨"§ 7, stk. 3", "6", 5⟩, ⟨"§ 7, stk. 3", "6", 6⟩, ⟨"§ 7, stk. 5", "7", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 5", "11", 1⟩, ⟨"§ 11, stk. 6", "11", 2⟩, ⟨"§ 12", "5", 1⟩, ⟨"§ 15, stk. 1", "4", 1⟩, ⟨"§ 15, stk. 1", "4", 2⟩, ⟨"§ 15, stk. 1", "5", 1⟩, ⟨"§ 15, stk. 1", "5", 2⟩, ⟨"§ 15, stk. 1", "5", 5⟩, ⟨"§ 15, stk. 1", "6", 1⟩, ⟨"§ 15, stk. 1", "6", 5⟩, ⟨"§ 15, stk. 1", "6", 6⟩, ⟨"§ 15, stk. 1", "7", 1⟩, ⟨"§ 15, stk. 1", "7", 2⟩, ⟨"§ 15, stk. 1", "7", 3⟩, ⟨"§ 15, stk. 1", "7", 4⟩, ⟨"§ 15, stk. 1", "8", 0⟩, ⟨"§ 15, stk. 1", "12", 0⟩, ⟨"§ 15, stk. 1", "3", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240131605
