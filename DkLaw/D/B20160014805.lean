import DkLaw.Basic

namespace DkLaw.D.B20160014805
open DkLaw

def law : Law :=
  ⟨"B20160014805", "/eli/lta/2016/148", "BEKH",
   "Bekendtgørelse om ikke-erhvervsmæssig sejlads og anden færdsel på Gudenåen med sidevandløb og søer fra Tørring til Randers", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 4, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 4, []⟩ (.node .leaf "4" ⟨"active", 6, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 6, []⟩ .leaf) "8" ⟨"active", 5, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 4", "14", 0⟩, ⟨"§ 3, stk. 4", "3", 3⟩, ⟨"§ 4, stk. 1", "7", 0⟩, ⟨"§ 4, stk. 1", "9", 0⟩, ⟨"§ 4, stk. 1", "10", 0⟩, ⟨"§ 4, stk. 2", "8", 0⟩, ⟨"§ 4, stk. 2", "10", 0⟩, ⟨"§ 4, stk. 6", "14", 0⟩, ⟨"§ 4, stk. 6", "4", 3⟩, ⟨"§ 4, stk. 6", "4", 4⟩, ⟨"§ 5, stk. 1", "2", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "2", 0⟩, ⟨"§ 5, stk. 2", "3", 0⟩, ⟨"§ 5, stk. 2", "14", 0⟩, ⟨"§ 6", "2", 0⟩, ⟨"§ 6", "4", 0⟩, ⟨"§ 6", "14", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "1", 0⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 7, stk. 6", "14", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "7", 4⟩, ⟨"§ 8, stk. 5", "14", 0⟩, ⟨"§ 9", "1", 0⟩, ⟨"§ 10, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 1", "9", 0⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 10, stk. 2", "9", 0⟩, ⟨"§ 10, stk. 4", "14", 0⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 12, stk. 1", "14", 0⟩, ⟨"§ 12, stk. 2", "1", 0⟩, ⟨"§ 14, stk. 1", "3", 3⟩, ⟨"§ 14, stk. 1", "4", 6⟩, ⟨"§ 14, stk. 1", "5", 2⟩, ⟨"§ 14, stk. 1", "6", 0⟩, ⟨"§ 14, stk. 1", "7", 6⟩, ⟨"§ 14, stk. 1", "8", 5⟩, ⟨"§ 14, stk. 1", "10", 4⟩, ⟨"§ 14, stk. 1", "12", 1⟩, ⟨"§ 14, stk. 1", "12", 2⟩, ⟨"§ 14, stk. 4", "14", 1⟩, ⟨"§ 19, stk. 1", "2", 0⟩, ⟨"§ 19, stk. 1", "3", 1⟩, ⟨"§ 19, stk. 1", "3", 2⟩, ⟨"§ 19, stk. 1", "3", 3⟩, ⟨"§ 19, stk. 1", "4", 1⟩, ⟨"§ 19, stk. 1", "4", 2⟩, ⟨"§ 19, stk. 1", "4", 3⟩, ⟨"§ 19, stk. 1", "4", 4⟩, ⟨"§ 19, stk. 1", "4", 5⟩, ⟨"§ 19, stk. 1", "7", 3⟩, ⟨"§ 19, stk. 1", "8", 2⟩, ⟨"§ 19, stk. 1", "10", 1⟩, ⟨"§ 19, stk. 1", "10", 2⟩, ⟨"§ 19, stk. 1", "11", 0⟩, ⟨"§ 19, stk. 1", "12", 2⟩, ⟨"§ 19, stk. 1", "5", 2⟩, ⟨"§ 19, stk. 1", "6", 0⟩, ⟨"§ 19, stk. 1", "7", 5⟩, ⟨"§ 19, stk. 1", "8", 4⟩, ⟨"§ 19, stk. 1", "10", 3⟩, ⟨"§ 19, stk. 1", "12", 1⟩, ⟨"§ 19, stk. 1", "5", 1⟩, ⟨"§ 19, stk. 1", "11", 2⟩, ⟨"§ 20, stk. 3", "20", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160014805
