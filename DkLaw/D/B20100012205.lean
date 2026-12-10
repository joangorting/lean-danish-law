import DkLaw.Basic

namespace DkLaw.D.B20100012205
open DkLaw

def law : Law :=
  ⟨"B20100012205", "/eli/lta/2010/122", "BEKH",
   "Bekendtgørelse om auktion over tilladelser til anvendelse af radiofrekvenser i radiofrekvensbåndene 2010-2025 MHz og 2500-2690 MHz", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 9, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 10, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 6, stk. 1", "2", 5⟩, ⟨"§ 6, stk. 1", "2", 7⟩, ⟨"§ 6, stk. 1", "5", 0⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 7, stk. 3", "1", 0⟩, ⟨"§ 10", "13", 0⟩, ⟨"§ 10", "14", 0⟩, ⟨"§ 11, stk. 2", "16", 0⟩, ⟨"§ 11, stk. 2", "19", 1⟩, ⟨"§ 11, stk. 2", "19", 3⟩, ⟨"§ 11, stk. 2", "19", 4⟩, ⟨"§ 11, stk. 3", "19", 0⟩, ⟨"§ 11, stk. 4", "11", 1⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 11, stk. 5", "16", 0⟩, ⟨"§ 11, stk. 5", "11", 3⟩, ⟨"§ 12", "14", 4⟩, ⟨"§ 12", "14", 5⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 14, stk. 5", "14", 1⟩, ⟨"§ 15, stk. 9", "14", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 19, stk. 1", "15", 1⟩, ⟨"§ 19, stk. 1", "15", 2⟩, ⟨"§ 19, stk. 1", "15", 3⟩, ⟨"§ 19, stk. 1", "15", 4⟩, ⟨"§ 19, stk. 1", "15", 5⟩, ⟨"§ 19, stk. 1", "15", 9⟩, ⟨"§ 19, stk. 1", "12", 0⟩, ⟨"§ 19, stk. 1", "13", 1⟩, ⟨"§ 19, stk. 1", "15", 0⟩, ⟨"§ 19, stk. 1", "16", 0⟩, ⟨"§ 19, stk. 1", "11", 1⟩, ⟨"§ 19, stk. 1", "11", 4⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "17", 0⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 1⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 20, stk. 1", "19", 1⟩, ⟨"§ 20, stk. 2", "16", 0⟩, ⟨"§ 20, stk. 2", "18", 0⟩, ⟨"§ 20, stk. 2", "17", 0⟩, ⟨"§ 20, stk. 3", "17", 0⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 3", "16", 0⟩, ⟨"§ 21, stk. 3", "18", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100012205
