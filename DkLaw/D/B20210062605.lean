import DkLaw.Basic

namespace DkLaw.D.B20210062605
open DkLaw

def law : Law :=
  ⟨"B20210062605", "/eli/lta/2021/626", "BEKH",
   "Bekendtgørelse om kompensation for faste stedbundne omkostninger til restriktionsramte institutioner på Kulturministeriet og Børne- og Undervisningsministeriets område som følge af COVID-19", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 7, []⟩ .leaf) "11" ⟨"active", 5, []⟩ (.node .leaf "12" ⟨"active", 5, []⟩ .leaf)) "13" ⟨"active", 4, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 3, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 9, []⟩ .leaf)) "6" ⟨"active", 5, []⟩ (.node (.node .leaf "7" ⟨"active", 4, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 2", "1", 2⟩, ⟨"§ 1, stk. 2", "1", 4⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "4", 0⟩, ⟨"§ 1, stk. 4", "1", 1⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4", "1", 2⟩, ⟨"§ 4", "9", 1⟩, ⟨"§ 5, stk. 1", "1", 1⟩, ⟨"§ 5, stk. 2", "1", 2⟩, ⟨"§ 5, stk. 3", "1", 2⟩, ⟨"§ 5, stk. 4", "1", 2⟩, ⟨"§ 5, stk. 5", "1", 2⟩, ⟨"§ 5, stk. 6", "1", 2⟩, ⟨"§ 5, stk. 6", "5", 3⟩, ⟨"§ 5, stk. 8", "1", 2⟩, ⟨"§ 5, stk. 8", "1", 3⟩, ⟨"§ 5, stk. 8", "5", 2⟩, ⟨"§ 5, stk. 8", "5", 3⟩, ⟨"§ 5, stk. 8", "5", 4⟩, ⟨"§ 5, stk. 8", "5", 5⟩, ⟨"§ 5, stk. 8", "5", 6⟩, ⟨"§ 6, stk. 1", "9", 3⟩, ⟨"§ 6, stk. 2", "1", 1⟩, ⟨"§ 6, stk. 2", "1", 2⟩, ⟨"§ 6, stk. 2", "1", 3⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 1", "1", 2⟩, ⟨"§ 9, stk. 1", "1", 3⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 9, stk. 1", "6", 5⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "6", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "7", 3⟩, ⟨"§ 9, stk. 4", "7", 4⟩, ⟨"§ 10, stk. 2", "7", 3⟩, ⟨"§ 10, stk. 2", "7", 4⟩, ⟨"§ 10, stk. 6", "10", 4⟩, ⟨"§ 10, stk. 6", "10", 5⟩, ⟨"§ 10, stk. 7", "10", 6⟩, ⟨"§ 11, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 2", "4", 0⟩, ⟨"§ 11, stk. 3", "6", 3⟩, ⟨"§ 11, stk. 5", "6", 5⟩, ⟨"§ 12, stk. 2", "9", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "6", 1⟩, ⟨"§ 12, stk. 3", "9", 3⟩, ⟨"§ 12, stk. 4", "6", 1⟩, ⟨"§ 12, stk. 4", "12", 3⟩, ⟨"§ 12, stk. 5", "12", 1⟩, ⟨"§ 13, stk. 1", "12", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 1", "12", 0⟩, ⟨"§ 14, stk. 2", "7", 3⟩, ⟨"§ 14, stk. 2", "7", 4⟩, ⟨"§ 16, stk. 3", "16", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210062605
