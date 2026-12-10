import DkLaw.Basic

namespace DkLaw.D.B20200116705
open DkLaw

def law : Law :=
  ⟨"B20200116705", "/eli/lta/2020/1167", "BEKH",
   "Bekendtgørelse om en midlertidig kompensationsordning for sæsonafhængige freelancere mv. med både A- og B-indkomst i økonomisk krise som følge af COVID-19", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 8, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 10, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "3", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 3", "4", 6⟩, ⟨"§ 3", "4", 3⟩, ⟨"§ 3", "4", 4⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 4", "4", 3⟩, ⟨"§ 4, stk. 8", "2", 0⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 7, stk. 2", "4", 6⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 3", "4", 3⟩, ⟨"§ 9, stk. 3", "4", 4⟩, ⟨"§ 9, stk. 5", "2", 0⟩, ⟨"§ 9, stk. 8", "21", 0⟩, ⟨"§ 9, stk. 8", "9", 2⟩, ⟨"§ 9, stk. 8", "9", 3⟩, ⟨"§ 9, stk. 8", "9", 4⟩, ⟨"§ 9, stk. 8", "9", 5⟩, ⟨"§ 9, stk. 8", "9", 6⟩, ⟨"§ 9, stk. 8", "9", 7⟩, ⟨"§ 9, stk. 9", "2", 0⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 5", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 12, stk. 1", "10", 6⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "7", 2⟩, ⟨"§ 15", "10", 0⟩, ⟨"§ 15", "11", 0⟩, ⟨"§ 15", "15", 0⟩, ⟨"§ 15", "19", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18, stk. 1", "6", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200116705
