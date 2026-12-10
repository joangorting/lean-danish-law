import DkLaw.Basic

namespace DkLaw.D.B20100050005
open DkLaw

def law : Law :=
  ⟨"B20100050005", "/eli/lta/2010/500", "BEKH",
   "Bekendtgørelse for Færøerne om forretningsorden for Fondsrådet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node (.node .leaf "12" ⟨"active", 5, []⟩ .leaf) "13" ⟨"active", 2, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 3, []⟩ .leaf) "17" ⟨"active", 6, []⟩ (.node .leaf "18" ⟨"active", 7, []⟩ .leaf))) "19" ⟨"active", 8, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 4", "3", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 8, stk. 1", "83", 2⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 3", "9", 4⟩, ⟨"§ 9, stk. 1", "8", 0⟩, ⟨"§ 9, stk. 4", "8", 0⟩, ⟨"§ 9, stk. 5", "7", 0⟩, ⟨"§ 9, stk. 5", "8", 0⟩, ⟨"§ 11, stk. 1", "3", 0⟩, ⟨"§ 11, stk. 1", "8", 3⟩, ⟨"§ 14, stk. 1", "3", 0⟩, ⟨"§ 14, stk. 1", "8", 3⟩, ⟨"§ 18, stk. 2", "6", 0⟩, ⟨"§ 18, stk. 2", "10", 0⟩, ⟨"§ 18, stk. 2", "10", 2⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 18, stk. 5", "18", 2⟩, ⟨"§ 18, stk. 6", "3", 0⟩, ⟨"§ 18, stk. 6", "6", 0⟩, ⟨"§ 18, stk. 6", "8", 0⟩, ⟨"§ 18, stk. 6", "10", 0⟩, ⟨"§ 18, stk. 6", "18", 2⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 4⟩, ⟨"§ 19, stk. 3", "19", 5⟩, ⟨"§ 19, stk. 3", "19", 6⟩, ⟨"§ 19, stk. 3", "19", 7⟩, ⟨"§ 19, stk. 4", "3", 0⟩, ⟨"§ 19, stk. 4", "8", 0⟩, ⟨"§ 19, stk. 5", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 1", "§ 83", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100050005
