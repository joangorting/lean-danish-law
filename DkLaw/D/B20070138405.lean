import DkLaw.Basic

namespace DkLaw.D.B20070138405
open DkLaw

def law : Law :=
  ⟨"B20070138405", "/eli/lta/2007/1384", "BEKH",
   "Bekendtgørelse for Færøerne om udarbejdelse af delårsrapporter for børsnoterede virksomheder omfattet af kongelig anordning om ikrafttræden for Færøerne af årsregnskabsloven (Delårsrapportbekendtgørel", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 2, stk. 1", "1", 2⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 1", "9", 0⟩, ⟨"§ 2, stk. 1", "10", 0⟩, ⟨"§ 2, stk. 2", "4", 0⟩, ⟨"§ 2, stk. 2", "5", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4", "2", 2⟩, ⟨"§ 4", "5", 0⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6", "1", 3⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 6", "9", 0⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 1", "1", 3⟩, ⟨"§ 7, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 2⟩, ⟨"§ 7, stk. 4", "7", 3⟩, ⟨"§ 9, stk. 1", "2", 1⟩, ⟨"§ 9, stk. 1", "6", 0⟩, ⟨"§ 9, stk. 2", "2", 1⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 2", "9", 3⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 12", "1", 0⟩, ⟨"§ 13", "1", 0⟩, ⟨"§ 16, stk. 2", "9", 2⟩, ⟨"§ 16, stk. 2", "9", 3⟩, ⟨"§ 16, stk. 3", "5", 3⟩, ⟨"§ 16, stk. 3", "7", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070138405
