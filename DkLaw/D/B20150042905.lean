import DkLaw.Basic

namespace DkLaw.D.B20150042905
open DkLaw

def law : Law :=
  ⟨"B20150042905", "/eli/lta/2015/429", "BEKH",
   "Bekendtgørelse om udelukkelse af indsatte fra fællesskab, herunder anbringelse i observationscelle m.v., i fængsler og arresthuse (bekendtgørelse om udelukkelse fra fællesskab)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 3, []⟩ (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 5, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "63", 0⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "9", 0⟩, ⟨"§ 1, stk. 2", "12", 0⟩, ⟨"§ 5, stk. 4", "23", 1⟩, ⟨"§ 5, stk. 4", "23", 2⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "6", 2⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10", "5", 4⟩, ⟨"§ 10", "5", 5⟩, ⟨"§ 10", "9", 2⟩, ⟨"§ 11, stk. 3", "9", 2⟩, ⟨"§ 14, stk. 2", "9", 2⟩, ⟨"§ 19, stk. 2", "20", 0⟩, ⟨"§ 19, stk. 2", "23", 0⟩, ⟨"§ 22, stk. 2", "22", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 63", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150042905
