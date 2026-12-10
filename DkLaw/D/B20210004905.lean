import DkLaw.Basic

namespace DkLaw.D.B20210004905
open DkLaw

def law : Law :=
  ⟨"B20210004905", "/eli/lta/2021/49", "BEKH",
   "Bekendtgørelse om en kompensationsordning i december 2020 for sæsonafhængige selvstændige i økonomisk krise som følge af COVID-19", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 13, []⟩ .leaf) "11" ⟨"active", 7, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 4, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 7, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "2", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 5", "2", 0⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 5⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 2", "6", 4⟩, ⟨"§ 6, stk. 3", "2", 0⟩, ⟨"§ 6, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 8, stk. 3", "4", 6⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 7", "4", 4⟩, ⟨"§ 10, stk. 9", "2", 0⟩, ⟨"§ 10, stk. 12", "21", 0⟩, ⟨"§ 10, stk. 12", "10", 2⟩, ⟨"§ 10, stk. 12", "10", 3⟩, ⟨"§ 10, stk. 12", "10", 4⟩, ⟨"§ 10, stk. 12", "10", 5⟩, ⟨"§ 10, stk. 12", "10", 6⟩, ⟨"§ 10, stk. 12", "10", 7⟩, ⟨"§ 10, stk. 12", "10", 8⟩, ⟨"§ 10, stk. 12", "10", 9⟩, ⟨"§ 10, stk. 12", "10", 10⟩, ⟨"§ 10, stk. 12", "10", 11⟩, ⟨"§ 10, stk. 13", "21", 0⟩, ⟨"§ 10, stk. 13", "7", 0⟩, ⟨"§ 10, stk. 13", "7", 1⟩, ⟨"§ 10, stk. 13", "7", 2⟩, ⟨"§ 11, stk. 2", "7", 0⟩, ⟨"§ 11, stk. 6", "11", 4⟩, ⟨"§ 11, stk. 6", "11", 5⟩, ⟨"§ 11, stk. 7", "11", 6⟩, ⟨"§ 12, stk. 2", "8", 2⟩, ⟨"§ 15, stk. 1", "16", 0⟩, ⟨"§ 15, stk. 1", "18", 0⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 1⟩, ⟨"§ 16, stk. 3", "16", 2⟩, ⟨"§ 17, stk. 1", "6", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 18, stk. 2", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210004905
