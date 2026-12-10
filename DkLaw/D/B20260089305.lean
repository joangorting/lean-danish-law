import DkLaw.Basic

namespace DkLaw.D.B20260089305
open DkLaw

def law : Law :=
  ⟨"B20260089305", "/eli/lta/2026/893", "BEKH",
   "Bekendtgørelse om tilladelseskriterier, vilkår og ansøgningsproces for etablering af direkte linjer på land- og søterritoriet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 8, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 8", "12", 0⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 12, stk. 5", "12", 1⟩, ⟨"§ 12, stk. 5", "12", 2⟩, ⟨"§ 12, stk. 6", "12", 1⟩, ⟨"§ 12, stk. 6", "12", 2⟩, ⟨"§ 12, stk. 7", "14", 0⟩, ⟨"§ 12, stk. 7", "12", 6⟩, ⟨"§ 12, stk. 8", "7", 0⟩, ⟨"§ 12, stk. 8", "12", 1⟩, ⟨"§ 12, stk. 8", "12", 2⟩, ⟨"§ 13, stk. 1", "12", 0⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14", "8", 0⟩, ⟨"§ 16, stk. 1", "12", 5⟩, ⟨"§ 16, stk. 1", "12", 6⟩, ⟨"§ 18, stk. 1", "8", 0⟩, ⟨"§ 18, stk. 3", "18", 1⟩, ⟨"§ 19, stk. 1", "18", 1⟩, ⟨"§ 19, stk. 2", "18", 1⟩, ⟨"§ 22", "12", 5⟩, ⟨"§ 22", "12", 6⟩, ⟨"§ 23, stk. 1", "18", 1⟩, ⟨"§ 23, stk. 1", "18", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260089305
