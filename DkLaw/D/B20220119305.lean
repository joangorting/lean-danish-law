import DkLaw.Basic

namespace DkLaw.D.B20220119305
open DkLaw

def law : Law :=
  ⟨"B20220119305", "/eli/lta/2022/1193", "BEKH",
   "Bekendtgørelse om en midlertidig lokal lønkompensationsordning på Kulturministeriet og Børne- og Undervisningsministeriets område til foreninger, selvejende institutioner og fonde m.v. med primært off", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 6, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 10, []⟩ .leaf) "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4", "11", 1⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 1", "1", 2⟩, ⟨"§ 5, stk. 2", "1", 1⟩, ⟨"§ 5, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "1", 1⟩, ⟨"§ 5, stk. 3", "1", 2⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 4⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 6", "14", 0⟩, ⟨"§ 5, stk. 7", "7", 5⟩, ⟨"§ 5, stk. 7", "8", 1⟩, ⟨"§ 6, stk. 1", "5", 6⟩, ⟨"§ 6, stk. 2", "1", 2⟩, ⟨"§ 6, stk. 6", "5", 6⟩, ⟨"§ 6, stk. 6", "1", 1⟩, ⟨"§ 6, stk. 6", "1", 2⟩, ⟨"§ 6, stk. 7", "5", 6⟩, ⟨"§ 6, stk. 8", "1", 1⟩, ⟨"§ 7, stk. 3", "8", 1⟩, ⟨"§ 7, stk. 4", "8", 0⟩, ⟨"§ 7, stk. 5", "8", 0⟩, ⟨"§ 7, stk. 5", "4", 0⟩, ⟨"§ 7, stk. 5", "6", 1⟩, ⟨"§ 7, stk. 5", "6", 4⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 7, stk. 7", "7", 5⟩, ⟨"§ 7, stk. 8", "1", 3⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 3⟩, ⟨"§ 8, stk. 1", "1", 3⟩, ⟨"§ 8, stk. 1", "6", 4⟩, ⟨"§ 8, stk. 1", "6", 5⟩, ⟨"§ 8, stk. 1", "6", 6⟩, ⟨"§ 8, stk. 1", "6", 7⟩, ⟨"§ 8, stk. 1", "5", 7⟩, ⟨"§ 8, stk. 1", "7", 5⟩, ⟨"§ 8, stk. 3", "7", 1⟩, ⟨"§ 8, stk. 4", "6", 9⟩, ⟨"§ 8, stk. 4", "6", 10⟩, ⟨"§ 9, stk. 2", "6", 9⟩, ⟨"§ 9, stk. 2", "6", 10⟩, ⟨"§ 9, stk. 6", "9", 4⟩, ⟨"§ 9, stk. 6", "9", 5⟩, ⟨"§ 9, stk. 7", "9", 6⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11", "1", 0⟩, ⟨"§ 11", "6", 1⟩, ⟨"§ 11", "5", 6⟩, ⟨"§ 11", "6", 4⟩, ⟨"§ 11", "6", 5⟩, ⟨"§ 11", "8", 1⟩, ⟨"§ 11", "6", 6⟩, ⟨"§ 11", "6", 7⟩, ⟨"§ 11", "4", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 5", "11", 0⟩, ⟨"§ 12, stk. 5", "13", 0⟩, ⟨"§ 12, stk. 5", "12", 3⟩, ⟨"§ 12, stk. 6", "6", 9⟩, ⟨"§ 12, stk. 6", "6", 10⟩, ⟨"§ 14, stk. 1", "5", 6⟩, ⟨"§ 14, stk. 1", "11", 0⟩, ⟨"§ 14, stk. 2", "12", 0⟩, ⟨"§ 15, stk. 4", "15", 1⟩, ⟨"§ 18", "6", 7⟩, ⟨"§ 19, stk. 3", "11", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220119305
