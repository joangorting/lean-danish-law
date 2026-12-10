import DkLaw.Basic

namespace DkLaw.D.B20060013005
open DkLaw

def law : Law :=
  ⟨"B20060013005", "/eli/lta/2006/130", "BEKH",
   "Bekendtgørelse om beregning af tjenestemandspensioner og om fordeling af pensionsbyrden i forbindelse med kommunalreformen", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 7, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 7, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 6", "3", 1⟩, ⟨"§ 4, stk. 1", "3", 1⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 2", "6", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "6", 7⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 2", "6", 7⟩, ⟨"§ 6, stk. 3", "5", 3⟩, ⟨"§ 6, stk. 3", "5", 4⟩, ⟨"§ 6, stk. 4", "6", 7⟩, ⟨"§ 6, stk. 5", "6", 2⟩, ⟨"§ 6, stk. 5", "6", 3⟩, ⟨"§ 6, stk. 5", "6", 4⟩, ⟨"§ 6, stk. 6", "6", 7⟩, ⟨"§ 6, stk. 7", "6", 2⟩, ⟨"§ 6, stk. 7", "6", 3⟩, ⟨"§ 6, stk. 7", "6", 4⟩, ⟨"§ 6, stk. 7", "6", 5⟩, ⟨"§ 6, stk. 7", "6", 6⟩, ⟨"§ 9, stk. 2", "3", 0⟩, ⟨"§ 9, stk. 2", "7", 0⟩, ⟨"§ 10, stk. 2", "11", 0⟩, ⟨"§ 10, stk. 2", "12", 0⟩, ⟨"§ 10, stk. 2", "10", 3⟩, ⟨"§ 10, stk. 2", "10", 4⟩, ⟨"§ 10, stk. 2", "10", 5⟩, ⟨"§ 10, stk. 2", "10", 6⟩, ⟨"§ 13", "10", 3⟩, ⟨"§ 13", "10", 4⟩, ⟨"§ 13", "10", 5⟩, ⟨"§ 13", "10", 6⟩, ⟨"§ 13", "11", 0⟩, ⟨"§ 13", "12", 0⟩, ⟨"§ 14", "1", 2⟩, ⟨"§ 16, stk. 1", "1", 0⟩, ⟨"§ 16, stk. 1", "6", 0⟩, ⟨"§ 16, stk. 1", "10", 0⟩, ⟨"§ 16, stk. 1", "15", 0⟩, ⟨"§ 16, stk. 1", "9", 0⟩, ⟨"§ 16, stk. 1", "3", 0⟩, ⟨"§ 16, stk. 1", "7", 0⟩, ⟨"§ 16, stk. 1", "17", 0⟩, ⟨"§ 16, stk. 2", "3", 1⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 17, stk. 1", "16", 1⟩, ⟨"§ 17, stk. 1", "16", 2⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 18", "16", 1⟩, ⟨"§ 18", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20060013005
