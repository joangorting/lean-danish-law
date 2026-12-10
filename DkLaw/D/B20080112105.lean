import DkLaw.Basic

namespace DkLaw.D.B20080112105
open DkLaw

def law : Law :=
  ⟨"B20080112105", "/eli/lta/2008/1121", "BEKH",
   "Bekendtgørelse for Færøerne om anvendelse af internationale regnskabsstandarder for virksomheder omfattet af lov om finansiel virksomhed, som sat i kraft for Færøerne ved kongelig anordning (Færøsk IF", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 4, []⟩ (.node (.node .leaf "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "1", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 1", "117", 0⟩, ⟨"§ 4, stk. 1", "119", 0⟩, ⟨"§ 4, stk. 1", "121", 0⟩, ⟨"§ 4, stk. 1", "124", 0⟩, ⟨"§ 4, stk. 1", "128", 0⟩, ⟨"§ 4, stk. 1", "130", 0⟩, ⟨"§ 4, stk. 1", "133", 0⟩, ⟨"§ 4, stk. 1", "136", 0⟩, ⟨"§ 4, stk. 1", "145", 0⟩, ⟨"§ 4, stk. 2", "136", 0⟩, ⟨"§ 4, stk. 3", "2", 0⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 4, stk. 3", "149", 1⟩, ⟨"§ 4, stk. 3", "149", 4⟩, ⟨"§ 4, stk. 3", "149", 5⟩, ⟨"§ 4, stk. 3", "149", 6⟩, ⟨"§ 4, stk. 3", "149", 7⟩, ⟨"§ 4, stk. 3", "149", 8⟩, ⟨"§ 4, stk. 3", "150", 2⟩, ⟨"§ 5, stk. 1", "58", 4⟩, ⟨"§ 5, stk. 1", "63", 3⟩, ⟨"§ 5, stk. 1", "63", 4⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 3", "7", 2⟩, ⟨"§ 8, stk. 1", "2", 0⟩, ⟨"§ 8, stk. 1", "3", 1⟩, ⟨"§ 8, stk. 1", "4", 0⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 8, stk. 1", "5", 2⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 10", "1", 0⟩, ⟨"§ 10", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 4, stk. 1", "§ 117", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 119", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 121", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 124", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 128", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 130", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 133", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 136", "missing_para"⟩, ⟨"§ 4, stk. 1", "§ 145", "missing_para"⟩, ⟨"§ 4, stk. 2", "§ 136", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 149", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 149", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 149", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 149", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 149", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 149", "missing_para"⟩, ⟨"§ 4, stk. 3", "§ 150", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 58", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 63", "missing_para"⟩, ⟨"§ 5, stk. 1", "§ 63", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080112105
