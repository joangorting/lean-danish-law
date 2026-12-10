import DkLaw.Basic

namespace DkLaw.D.B20260098605
open DkLaw

def law : Law :=
  ⟨"B20260098605", "/eli/lta/2026/986", "BEKH",
   "Bekendtgørelse om lektorkvalificering, lektorbedømmelse og docentbedømmelse af undervisere ved erhvervsakademier, professionshøjskoler, Danmarks Medie- og Journalisthøjskole og visse maritime uddannel", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 4, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "1", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "4", 1⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 7, stk. 5", "3", 0⟩, ⟨"§ 9, stk. 2", "7", 3⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 10, stk. 1", "8", 3⟩, ⟨"§ 10, stk. 3", "1", 0⟩, ⟨"§ 10, stk. 3", "9", 0⟩, ⟨"§ 10, stk. 5", "10", 1⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 11", "13", 0⟩, ⟨"§ 11", "20", 0⟩, ⟨"§ 11", "7", 0⟩, ⟨"§ 11", "10", 0⟩, ⟨"§ 12", "1", 0⟩, ⟨"§ 13, stk. 1", "1", 0⟩, ⟨"§ 14, stk. 1", "13", 1⟩, ⟨"§ 14, stk. 1", "13", 2⟩, ⟨"§ 15, stk. 1", "13", 3⟩, ⟨"§ 16, stk. 1", "15", 2⟩, ⟨"§ 16, stk. 5", "16", 1⟩, ⟨"§ 17, stk. 1", "1", 0⟩, ⟨"§ 17, stk. 2", "13", 2⟩, ⟨"§ 22, stk. 3", "22", 2⟩, ⟨"§ 22, stk. 5", "1", 0⟩, ⟨"§ 22, stk. 6", "22", 4⟩, ⟨"§ 22, stk. 6", "22", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260098605
