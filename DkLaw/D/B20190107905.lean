import DkLaw.Basic

namespace DkLaw.D.B20190107905
open DkLaw

def law : Law :=
  ⟨"B20190107905", "/eli/lta/2019/1079", "BEKH",
   "Bekendtgørelse om tvangsprotokoller og optegnelser samt registrering og indberetning af tvang samt udskrivningsaftaler og koordinationsplaner på psykiatriske afdelinger", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 11", "21", 8⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 20, stk. 1", "2", 0⟩, ⟨"§ 20, stk. 1", "14", 0⟩, ⟨"§ 20, stk. 1", "17", 0⟩, ⟨"§ 20, stk. 1", "19", 0⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 21", "20", 1⟩, ⟨"§ 21", "20", 2⟩, ⟨"§ 21", "2", 0⟩, ⟨"§ 21", "14", 0⟩, ⟨"§ 21", "17", 0⟩, ⟨"§ 21", "19", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 11", "§ 21, stk. 8", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190107905
