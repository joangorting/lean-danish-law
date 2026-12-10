import DkLaw.Basic

namespace DkLaw.D.B20220019605
open DkLaw

def law : Law :=
  ⟨"B20220019605", "/eli/lta/2022/196", "BEKH",
   "Bekendtgørelse om en målrettet lønkompensationsordning på Kulturministeriet og Børne- og Undervisningsministeriets område fra december 2021 til januar 2022 til foreninger, selvejende institutioner og ", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 9, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 7, []⟩ .leaf)) "6" ⟨"active", 11, []⟩ (.node (.node .leaf "7" ⟨"active", 8, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 7, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "4", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 5", "4", 0⟩, ⟨"§ 1, stk. 5", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 4", "11", 1⟩, ⟨"§ 4", "1", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 3⟩, ⟨"§ 5, stk. 6", "13", 0⟩, ⟨"§ 5, stk. 7", "7", 7⟩, ⟨"§ 5, stk. 7", "8", 1⟩, ⟨"§ 6, stk. 1", "5", 6⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 6", "1", 2⟩, ⟨"§ 6, stk. 6", "5", 6⟩, ⟨"§ 6, stk. 6", "1", 1⟩, ⟨"§ 6, stk. 7", "5", 6⟩, ⟨"§ 6, stk. 11", "1", 0⟩, ⟨"§ 7, stk. 2", "8", 1⟩, ⟨"§ 7, stk. 3", "8", 0⟩, ⟨"§ 7, stk. 5", "7", 1⟩, ⟨"§ 7, stk. 6", "8", 0⟩, ⟨"§ 7, stk. 6", "4", 0⟩, ⟨"§ 7, stk. 6", "6", 1⟩, ⟨"§ 7, stk. 6", "6", 7⟩, ⟨"§ 7, stk. 7", "7", 6⟩, ⟨"§ 7, stk. 8", "7", 6⟩, ⟨"§ 8, stk. 1", "6", 1⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 1", "5", 3⟩, ⟨"§ 8, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 1", "6", 3⟩, ⟨"§ 8, stk. 1", "6", 4⟩, ⟨"§ 8, stk. 1", "6", 5⟩, ⟨"§ 8, stk. 1", "6", 7⟩, ⟨"§ 8, stk. 1", "5", 6⟩, ⟨"§ 8, stk. 1", "7", 7⟩, ⟨"§ 8, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 3", "6", 9⟩, ⟨"§ 8, stk. 3", "6", 10⟩, ⟨"§ 9, stk. 2", "6", 9⟩, ⟨"§ 9, stk. 2", "6", 10⟩, ⟨"§ 9, stk. 6", "9", 4⟩, ⟨"§ 9, stk. 6", "9", 5⟩, ⟨"§ 9, stk. 7", "9", 6⟩, ⟨"§ 10, stk. 1", "8", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 11, stk. 1", "1", 2⟩, ⟨"§ 11, stk. 1", "6", 1⟩, ⟨"§ 11, stk. 1", "5", 6⟩, ⟨"§ 11, stk. 1", "6", 4⟩, ⟨"§ 11, stk. 1", "6", 5⟩, ⟨"§ 11, stk. 1", "8", 1⟩, ⟨"§ 11, stk. 1", "6", 6⟩, ⟨"§ 11, stk. 1", "6", 7⟩, ⟨"§ 11, stk. 1", "6", 8⟩, ⟨"§ 11, stk. 1", "6", 9⟩, ⟨"§ 11, stk. 1", "6", 10⟩, ⟨"§ 11, stk. 1", "6", 11⟩, ⟨"§ 11, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "11", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 4", "11", 1⟩, ⟨"§ 12, stk. 4", "12", 2⟩, ⟨"§ 12, stk. 5", "12", 4⟩, ⟨"§ 12, stk. 6", "13", 0⟩, ⟨"§ 12, stk. 6", "12", 4⟩, ⟨"§ 12, stk. 6", "12", 9⟩, ⟨"§ 12, stk. 7", "6", 9⟩, ⟨"§ 12, stk. 7", "6", 10⟩, ⟨"§ 13, stk. 1", "5", 6⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 2", "12", 0⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 17", "6", 7⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220019605
