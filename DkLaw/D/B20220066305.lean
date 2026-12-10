import DkLaw.Basic

namespace DkLaw.D.B20220066305
open DkLaw

def law : Law :=
  ⟨"B20220066305", "/eli/lta/2022/663", "BEKH",
   "Bekendtgørelse om en midlertidig lokal lønkompensationsordning til virksomheder i økonomisk krise som følge af COVID-19", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 7, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 11, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2", "9", 1⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 1", "1", 2⟩, ⟨"§ 3, stk. 2", "1", 1⟩, ⟨"§ 3, stk. 2", "1", 2⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "1", 1⟩, ⟨"§ 3, stk. 3", "1", 2⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 4⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 3, stk. 6", "12", 1⟩, ⟨"§ 4, stk. 1", "3", 6⟩, ⟨"§ 4, stk. 2", "1", 2⟩, ⟨"§ 4, stk. 6", "3", 6⟩, ⟨"§ 4, stk. 6", "1", 1⟩, ⟨"§ 4, stk. 6", "1", 2⟩, ⟨"§ 4, stk. 7", "3", 6⟩, ⟨"§ 4, stk. 8", "1", 1⟩, ⟨"§ 5, stk. 1", "1", 3⟩, ⟨"§ 5, stk. 2", "6", 1⟩, ⟨"§ 5, stk. 3", "6", 0⟩, ⟨"§ 5, stk. 4", "1", 3⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 1", "4", 1⟩, ⟨"§ 6, stk. 1", "3", 2⟩, ⟨"§ 6, stk. 1", "3", 3⟩, ⟨"§ 6, stk. 1", "1", 3⟩, ⟨"§ 6, stk. 1", "4", 4⟩, ⟨"§ 6, stk. 1", "4", 5⟩, ⟨"§ 6, stk. 1", "4", 6⟩, ⟨"§ 6, stk. 1", "4", 7⟩, ⟨"§ 6, stk. 3", "3", 5⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 4", "17", 0⟩, ⟨"§ 6, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 5", "4", 9⟩, ⟨"§ 6, stk. 5", "4", 10⟩, ⟨"§ 7, stk. 2", "4", 9⟩, ⟨"§ 7, stk. 2", "4", 10⟩, ⟨"§ 7, stk. 6", "7", 4⟩, ⟨"§ 7, stk. 6", "7", 5⟩, ⟨"§ 7, stk. 7", "7", 6⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 9", "4", 1⟩, ⟨"§ 9", "3", 6⟩, ⟨"§ 9", "4", 4⟩, ⟨"§ 9", "4", 5⟩, ⟨"§ 9", "6", 1⟩, ⟨"§ 9", "4", 6⟩, ⟨"§ 9", "4", 7⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "9", 1⟩, ⟨"§ 10, stk. 3", "10", 2⟩, ⟨"§ 10, stk. 4", "10", 3⟩, ⟨"§ 10, stk. 5", "11", 0⟩, ⟨"§ 10, stk. 5", "12", 0⟩, ⟨"§ 10, stk. 5", "10", 3⟩, ⟨"§ 10, stk. 6", "4", 9⟩, ⟨"§ 10, stk. 6", "4", 10⟩, ⟨"§ 12, stk. 1", "3", 6⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 2", "9", 0⟩, ⟨"§ 12, stk. 3", "9", 0⟩, ⟨"§ 12, stk. 4", "9", 1⟩, ⟨"§ 13, stk. 4", "13", 1⟩, ⟨"§ 16", "4", 7⟩, ⟨"§ 18, stk. 3", "9", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220066305
