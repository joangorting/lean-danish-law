import DkLaw.Basic

namespace DkLaw.D.B20110055105
open DkLaw

def law : Law :=
  ⟨"B20110055105", "/eli/lta/2011/551", "BEKH",
   "Bekendtgørelse om særlige køretøjer på havne- og terminalområder (Godshåndtering og rangering af sættevogne)", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 7, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "9", 2⟩, ⟨"§ 3", "9", 3⟩, ⟨"§ 7, stk. 1", "1", 1⟩, ⟨"§ 7, stk. 2", "1", 1⟩, ⟨"§ 7, stk. 3", "1", 1⟩, ⟨"§ 9, stk. 1", "2", 0⟩, ⟨"§ 9, stk. 1", "3", 0⟩, ⟨"§ 9, stk. 2", "2", 0⟩, ⟨"§ 9, stk. 3", "3", 0⟩, ⟨"§ 9, stk. 5", "2", 0⟩, ⟨"§ 9, stk. 5", "3", 0⟩, ⟨"§ 10, stk. 1", "7", 2⟩, ⟨"§ 10, stk. 1", "7", 4⟩, ⟨"§ 10, stk. 1", "7", 5⟩, ⟨"§ 10, stk. 1", "7", 6⟩, ⟨"§ 10, stk. 1", "7", 7⟩, ⟨"§ 10, stk. 1", "8", 1⟩, ⟨"§ 10, stk. 1", "8", 2⟩, ⟨"§ 10, stk. 2", "7", 4⟩, ⟨"§ 10, stk. 2", "8", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110055105
