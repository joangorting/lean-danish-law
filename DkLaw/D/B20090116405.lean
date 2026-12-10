import DkLaw.Basic

namespace DkLaw.D.B20090116405
open DkLaw

def law : Law :=
  ⟨"B20090116405", "/eli/lta/2009/1164", "BEKH",
   "Bekendtgørelse om disciplinære foranstaltninger og disciplinærsagers behandling i anstalter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "2" ⟨"active", 3, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 5, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 6", "5", 5⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 10, stk. 4", "11", 1⟩, ⟨"§ 10, stk. 4", "11", 0⟩, ⟨"§ 10, stk. 4", "13", 0⟩, ⟨"§ 11, stk. 2", "10", 4⟩, ⟨"§ 12, stk. 3", "11", 1⟩, ⟨"§ 12, stk. 3", "11", 2⟩, ⟨"§ 13, stk. 1", "11", 0⟩, ⟨"§ 13, stk. 1", "12", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20090116405
