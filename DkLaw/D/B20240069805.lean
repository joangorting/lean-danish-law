import DkLaw.Basic

namespace DkLaw.D.B20240069805
open DkLaw

def law : Law :=
  ⟨"B20240069805", "/eli/lta/2024/698", "BEKH",
   "Bekendtgørelse om betaling af udgifter til sygebehandling og hjælpemidler efter lov om arbejdsskadesikring i Grønland", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 2⟩, ⟨"§ 3", "4", 0⟩, ⟨"§ 4, stk. 3", "1", 0⟩, ⟨"§ 5", "2", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 3", "5", 0⟩, ⟨"§ 6, stk. 3", "6", 4⟩, ⟨"§ 6, stk. 3", "6", 5⟩, ⟨"§ 6, stk. 3", "6", 6⟩, ⟨"§ 6, stk. 4", "2", 0⟩, ⟨"§ 6, stk. 5", "2", 0⟩, ⟨"§ 6, stk. 6", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 5⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "14", 3⟩, ⟨"§ 7, stk. 2", "6", 5⟩, ⟨"§ 7, stk. 2", "6", 6⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 7, stk. 2", "§ 14", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240069805
