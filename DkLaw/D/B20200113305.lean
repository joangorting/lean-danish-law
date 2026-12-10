import DkLaw.Basic

namespace DkLaw.D.B20200113305
open DkLaw

def law : Law :=
  ⟨"B20200113305", "/eli/lta/2020/1133", "BEKH",
   "Bekendtgørelse om en midlertidig lønkompensationsordning på Erhvervsministeriets område til foreninger, selvejende institutioner og fonde m.v. med primært offentlig finansiering, der er i økonomisk kr", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 9, []⟩ .leaf)) "6" ⟨"active", 9, []⟩ (.node (.node .leaf "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 6, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 5, stk. 1", "6", 3⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "1", 5⟩, ⟨"§ 5, stk. 5", "1", 5⟩, ⟨"§ 5, stk. 5", "6", 5⟩, ⟨"§ 5, stk. 7", "13", 0⟩, ⟨"§ 5, stk. 9", "7", 4⟩, ⟨"§ 5, stk. 9", "9", 4⟩, ⟨"§ 6, stk. 1", "5", 7⟩, ⟨"§ 6, stk. 1", "5", 6⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 5", "5", 7⟩, ⟨"§ 6, stk. 5", "1", 1⟩, ⟨"§ 6, stk. 6", "5", 7⟩, ⟨"§ 7, stk. 2", "7", 4⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 3", "8", 1⟩, ⟨"§ 7, stk. 4", "8", 0⟩, ⟨"§ 7, stk. 4", "4", 0⟩, ⟨"§ 7, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 4", "6", 3⟩, ⟨"§ 7, stk. 5", "7", 4⟩, ⟨"§ 7, stk. 6", "7", 4⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 3⟩, ⟨"§ 8, stk. 1", "1", 5⟩, ⟨"§ 8, stk. 1", "6", 3⟩, ⟨"§ 8, stk. 1", "6", 4⟩, ⟨"§ 8, stk. 1", "6", 6⟩, ⟨"§ 8, stk. 1", "6", 5⟩, ⟨"§ 8, stk. 2", "7", 4⟩, ⟨"§ 8, stk. 2", "9", 4⟩, ⟨"§ 8, stk. 3", "6", 8⟩, ⟨"§ 8, stk. 3", "6", 9⟩, ⟨"§ 9, stk. 2", "6", 8⟩, ⟨"§ 9, stk. 2", "6", 9⟩, ⟨"§ 9, stk. 5", "9", 4⟩, ⟨"§ 9, stk. 6", "9", 5⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 1", "5", 7⟩, ⟨"§ 11, stk. 1", "6", 3⟩, ⟨"§ 11, stk. 1", "6", 5⟩, ⟨"§ 11, stk. 1", "6", 6⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 2⟩, ⟨"§ 11, stk. 5", "11", 2⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13", "5", 7⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "11", 1⟩, ⟨"§ 16", "6", 6⟩, ⟨"§ 18, stk. 2", "6", 8⟩, ⟨"§ 18, stk. 2", "6", 9⟩, ⟨"§ 18, stk. 2", "8", 3⟩, ⟨"§ 18, stk. 2", "9", 2⟩, ⟨"§ 18, stk. 3", "6", 6⟩, ⟨"§ 18, stk. 3", "8", 1⟩, ⟨"§ 18, stk. 3", "11", 1⟩, ⟨"§ 18, stk. 3", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20200113305
