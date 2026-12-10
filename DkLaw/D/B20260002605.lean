import DkLaw.Basic

namespace DkLaw.D.B20260002605
open DkLaw

def law : Law :=
  ⟨"B20260002605", "/eli/lta/2026/26", "BEKH",
   "Bekendtgørelse om arbejdsløshedsforsikring ved arbejde m.v. inden for EØS, Færøerne og i det øvrige udland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 6, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 4, []⟩ (.node .leaf "17" ⟨"active", 7, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 7, []⟩ .leaf) "3" ⟨"active", 5, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "4", 0⟩, ⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 2, stk. 2", "2", 4⟩, ⟨"§ 2, stk. 4", "2", 3⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 2", "3", 3⟩, ⟨"§ 4, stk. 2", "3", 4⟩, ⟨"§ 4, stk. 2", "3", 5⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 4", "8", 2⟩, ⟨"§ 8, stk. 4", "8", 3⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 13", "14", 0⟩, ⟨"§ 13", "15", 0⟩, ⟨"§ 15, stk. 2", "1", 3⟩, ⟨"§ 15, stk. 2", "2", 2⟩, ⟨"§ 15, stk. 2", "2", 3⟩, ⟨"§ 17, stk. 1", "2", 3⟩, ⟨"§ 17, stk. 6", "17", 3⟩, ⟨"§ 17, stk. 6", "17", 4⟩, ⟨"§ 17, stk. 7", "17", 4⟩, ⟨"§ 18, stk. 2", "2", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260002605
