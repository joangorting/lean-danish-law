import DkLaw.Basic

namespace DkLaw.D.B20100049905
open DkLaw

def law : Law :=
  ⟨"B20100049905", "/eli/lta/2010/499", "BEKH",
   "Bekendtgørelse for Færøerne om forretningsorden for Det Finansielle Virksomhedsråd", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 6, []⟩ (.node .leaf "17" ⟨"active", 7, []⟩ .leaf))) "18" ⟨"active", 8, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 4, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 4", "4", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 13, stk. 1", "4", 0⟩, ⟨"§ 17, stk. 2", "7", 0⟩, ⟨"§ 17, stk. 2", "5", 2⟩, ⟨"§ 17, stk. 3", "17", 2⟩, ⟨"§ 17, stk. 6", "17", 2⟩, ⟨"§ 18, stk. 1", "18", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "18", 4⟩, ⟨"§ 18, stk. 3", "18", 5⟩, ⟨"§ 18, stk. 3", "18", 6⟩, ⟨"§ 18, stk. 3", "18", 7⟩, ⟨"§ 18, stk. 4", "4", 0⟩, ⟨"§ 18, stk. 4", "11", 3⟩, ⟨"§ 18, stk. 5", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20100049905
