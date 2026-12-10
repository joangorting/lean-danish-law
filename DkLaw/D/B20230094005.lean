import DkLaw.Basic

namespace DkLaw.D.B20230094005
open DkLaw

def law : Law :=
  ⟨"B20230094005", "/eli/lta/2023/940", "BEKH",
   "Bekendtgørelse for Færøerne om udelukkelse af indsatte fra fællesskab, herunder anbringelse i observationscelle m.v., i Færøerne Arrest (bekendtgørelse om udelukkelse fra fællesskab)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "63", 0⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "9", 0⟩, ⟨"§ 1, stk. 2", "12", 0⟩, ⟨"§ 5, stk. 4", "21", 1⟩, ⟨"§ 5, stk. 4", "21", 2⟩, ⟨"§ 6, stk. 1", "7", 0⟩, ⟨"§ 7", "6", 0⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "6", 2⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10", "5", 4⟩, ⟨"§ 10", "5", 5⟩, ⟨"§ 10", "9", 2⟩, ⟨"§ 11, stk. 3", "9", 2⟩, ⟨"§ 17, stk. 2", "20", 0⟩, ⟨"§ 17, stk. 2", "21", 0⟩, ⟨"§ 20, stk. 2", "20", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 2", "§ 63", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20230094005
