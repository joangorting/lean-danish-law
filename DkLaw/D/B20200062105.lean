import DkLaw.Basic

namespace DkLaw.D.B20200062105
open DkLaw

def law : Law :=
  ⟨"B20200062105", "/eli/lta/2020/621", "BEKH",
   "Bekendtgørelse om en midlertidig kompensationsordning for selvstændige mv. i økonomisk krise som følge af COVID-19", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 14, []⟩ .leaf) "11" ⟨"active", 9, []⟩ (.node (.node .leaf "12" ⟨"active", 7, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "2", 0⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 4", "2", 0⟩, ⟨"§ 2", "4", 6⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 7", "4", 1⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 5⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 2", "6", 4⟩, ⟨"§ 6, stk. 3", "2", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 6, stk. 4", "5", 3⟩, ⟨"§ 6, stk. 4", "5", 2⟩, ⟨"§ 6, stk. 4", "6", 2⟩, ⟨"§ 7", "10", 14⟩, ⟨"§ 9, stk. 2", "10", 0⟩, ⟨"§ 9, stk. 2", "11", 0⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 7", "4", 5⟩, ⟨"§ 10, stk. 9", "2", 0⟩, ⟨"§ 10, stk. 10", "5", 5⟩, ⟨"§ 10, stk. 13", "22", 0⟩, ⟨"§ 10, stk. 13", "10", 2⟩, ⟨"§ 10, stk. 13", "10", 3⟩, ⟨"§ 10, stk. 13", "10", 4⟩, ⟨"§ 10, stk. 13", "10", 5⟩, ⟨"§ 10, stk. 13", "10", 6⟩, ⟨"§ 10, stk. 13", "10", 7⟩, ⟨"§ 10, stk. 13", "10", 8⟩, ⟨"§ 10, stk. 13", "10", 9⟩, ⟨"§ 10, stk. 13", "10", 10⟩, ⟨"§ 10, stk. 13", "10", 11⟩, ⟨"§ 10, stk. 13", "10", 12⟩, ⟨"§ 10, stk. 14", "22", 0⟩, ⟨"§ 10, stk. 14", "7", 0⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 3", "4", 5⟩, ⟨"§ 11, stk. 5", "2", 0⟩, ⟨"§ 11, stk. 6", "5", 5⟩, ⟨"§ 11, stk. 9", "22", 0⟩, ⟨"§ 11, stk. 9", "11", 2⟩, ⟨"§ 11, stk. 9", "11", 3⟩, ⟨"§ 11, stk. 9", "11", 4⟩, ⟨"§ 11, stk. 9", "11", 5⟩, ⟨"§ 11, stk. 9", "11", 6⟩, ⟨"§ 11, stk. 9", "11", 7⟩, ⟨"§ 11, stk. 9", "11", 8⟩, ⟨"§ 12, stk. 2", "7", 0⟩, ⟨"§ 12, stk. 6", "12", 4⟩, ⟨"§ 12, stk. 6", "12", 5⟩, ⟨"§ 12, stk. 7", "12", 6⟩, ⟨"§ 13, stk. 1", "12", 7⟩, ⟨"§ 13, stk. 2", "10", 13⟩, ⟨"§ 13, stk. 2", "11", 9⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 1", "19", 0⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 18", "6", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 20, stk. 2", "7", 0⟩, ⟨"§ 23, stk. 4", "23", 1⟩, ⟨"§ 23, stk. 5", "7", 0⟩, ⟨"§ 23, stk. 5", "10", 14⟩, ⟨"§ 23, stk. 5", "12", 2⟩, ⟨"§ 23, stk. 5", "20", 2⟩, ⟨"§ 23, stk. 5", "23", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200062105
