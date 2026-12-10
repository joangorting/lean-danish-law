import DkLaw.Basic

namespace DkLaw.D.A20200185330
open DkLaw

def law : Law :=
  ⟨"A20200185330", "/eli/lta/2020/1853", "LOVH",
   "Lov om videnskabsetisk behandling af kliniske afprøvninger af medicinsk udstyr m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 7, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 6, []⟩ (.node (.node .leaf "19" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf))) "20" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 1, []⟩ (.node (.node .leaf "25" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 10, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 10", "4", 3⟩, ⟨"§ 5, stk. 1", "4", 6⟩, ⟨"§ 7, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 3", "8", 2⟩, ⟨"§ 16, stk. 2", "16", 1⟩, ⟨"§ 18, stk. 2", "20", 0⟩, ⟨"§ 18, stk. 3", "1", 0⟩, ⟨"§ 18, stk. 3", "17", 0⟩, ⟨"§ 18, stk. 3", "20", 0⟩, ⟨"§ 18, stk. 4", "20", 0⟩, ⟨"§ 18, stk. 5", "22", 0⟩, ⟨"§ 18, stk. 6", "21", 0⟩, ⟨"§ 25, stk. 2", "19", 0⟩, ⟨"§ 25, stk. 2", "24", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200185330
