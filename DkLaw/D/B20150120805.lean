import DkLaw.Basic

namespace DkLaw.D.B20150120805
open DkLaw

def law : Law :=
  ⟨"B20150120805", "/eli/lta/2015/1208", "BEKH",
   "Bekendtgørelse om tilskud til etablering af særlige levesteder for bilag IV-arter", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 6, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 4", "1", 0⟩, ⟨"§ 6", "1", 0⟩, ⟨"§ 6", "11", 0⟩, ⟨"§ 7, stk. 1", "7", 2⟩, ⟨"§ 7, stk. 1", "7", 3⟩, ⟨"§ 7, stk. 1", "7", 4⟩, ⟨"§ 7, stk. 1", "7", 5⟩, ⟨"§ 7, stk. 1", "7", 6⟩, ⟨"§ 7, stk. 3", "3", 0⟩, ⟨"§ 7, stk. 4", "3", 0⟩, ⟨"§ 7, stk. 5", "1", 0⟩, ⟨"§ 7, stk. 5", "3", 0⟩, ⟨"§ 8, stk. 1", "13", 0⟩, ⟨"§ 8, stk. 1", "15", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 9", "3", 0⟩, ⟨"§ 10, stk. 2", "1", 0⟩, ⟨"§ 10, stk. 3", "1", 0⟩, ⟨"§ 10, stk. 6", "1", 0⟩, ⟨"§ 10, stk. 6", "10", 1⟩, ⟨"§ 12, stk. 3", "12", 2⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 14", "2", 0⟩, ⟨"§ 15, stk. 5", "15", 3⟩, ⟨"§ 19, stk. 1", "8", 1⟩, ⟨"§ 19, stk. 1", "8", 4⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150120805
