import DkLaw.Basic

namespace DkLaw.D.B20240126905
open DkLaw

def law : Law :=
  ⟨"B20240126905", "/eli/lta/2024/1269", "BEKH",
   "Bekendtgørelse om test af vedvarende energi-anlæg på havet på maksimalt 3 MW med henblik på forskning, udvikling eller demonstration af nye projekter, teknologier og processer", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 3, []⟩ .leaf)) "5" ⟨"active", 6, []⟩ (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 5, stk. 1", "22 a", 1⟩, ⟨"§ 5, stk. 3", "3", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 22 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240126905
