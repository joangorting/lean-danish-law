import DkLaw.Basic

namespace DkLaw.D.B20190031905
open DkLaw

def law : Law :=
  ⟨"B20190031905", "/eli/lta/2019/319", "BEKH",
   "Bekendtgørelse om tilladelse til udlejning af arealer til campering og om indretning og benyttelse af campingpladser", "Campingreglementet",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 10, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 10, []⟩ (.node (.node .leaf "12" ⟨"active", 6, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 6, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 2", "2", 0⟩, ⟨"§ 4", "10", 0⟩, ⟨"§ 4", "11", 0⟩, ⟨"§ 4", "12", 0⟩, ⟨"§ 4", "13", 0⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 8", "7", 1⟩, ⟨"§ 8", "7", 2⟩, ⟨"§ 8", "7", 3⟩, ⟨"§ 9, stk. 2", "3", 2⟩, ⟨"§ 10, stk. 3", "3", 1⟩, ⟨"§ 10, stk. 4", "23", 3⟩, ⟨"§ 10, stk. 5", "3", 0⟩, ⟨"§ 10, stk. 5", "5", 0⟩, ⟨"§ 10, stk. 5", "23", 4⟩, ⟨"§ 11, stk. 10", "16", 1⟩, ⟨"§ 12, stk. 6", "11", 2⟩, ⟨"§ 12, stk. 6", "11", 3⟩, ⟨"§ 12, stk. 6", "11", 4⟩, ⟨"§ 12, stk. 6", "11", 7⟩, ⟨"§ 12, stk. 6", "11", 8⟩, ⟨"§ 13, stk. 2", "11", 2⟩, ⟨"§ 13, stk. 2", "11", 5⟩, ⟨"§ 13, stk. 2", "11", 7⟩, ⟨"§ 16, stk. 1", "10", 7⟩, ⟨"§ 16, stk. 4", "16", 2⟩, ⟨"§ 16, stk. 4", "16", 3⟩, ⟨"§ 16, stk. 6", "16", 1⟩, ⟨"§ 16, stk. 6", "16", 5⟩, ⟨"§ 18, stk. 1", "14", 1⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 20", "2", 0⟩, ⟨"§ 20", "10", 0⟩, ⟨"§ 20", "13", 0⟩, ⟨"§ 21, stk. 2", "16", 0⟩, ⟨"§ 21, stk. 2", "17", 0⟩, ⟨"§ 22, stk. 1", "6", 1⟩, ⟨"§ 22, stk. 1", "6", 2⟩, ⟨"§ 22, stk. 1", "14", 1⟩, ⟨"§ 22, stk. 1", "14", 2⟩, ⟨"§ 22, stk. 1", "15", 0⟩, ⟨"§ 22, stk. 1", "16", 1⟩, ⟨"§ 22, stk. 1", "16", 2⟩, ⟨"§ 22, stk. 1", "16", 4⟩, ⟨"§ 22, stk. 1", "16", 5⟩, ⟨"§ 22, stk. 1", "2", 0⟩, ⟨"§ 22, stk. 1", "9", 1⟩, ⟨"§ 22, stk. 1", "10", 2⟩, ⟨"§ 22, stk. 1", "10", 6⟩, ⟨"§ 22, stk. 1", "10", 7⟩, ⟨"§ 22, stk. 1", "11", 0⟩, ⟨"§ 22, stk. 1", "12", 0⟩, ⟨"§ 22, stk. 1", "13", 0⟩, ⟨"§ 22, stk. 1", "16", 6⟩, ⟨"§ 22, stk. 1", "18", 2⟩, ⟨"§ 22, stk. 1", "18", 3⟩, ⟨"§ 23, stk. 3", "10", 4⟩, ⟨"§ 23, stk. 4", "10", 5⟩, ⟨"§ 23, stk. 4", "10", 2⟩, ⟨"§ 23, stk. 4", "10", 3⟩, ⟨"§ 23, stk. 4", "10", 4⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190031905
