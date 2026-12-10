import DkLaw.Basic

namespace DkLaw.D.B20170130705
open DkLaw

def law : Law :=
  ⟨"B20170130705", "/eli/lta/2017/1307", "BEKH",
   "Bekendtgørelse om Skatterådets satser for 2018 vedrørende fradrag for befordring mellem hjem og arbejdsplads og udbetaling af skattefri godtgørelse for erhvervsmæssig befordring", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 4, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "2", 0⟩, ⟨"§ 10", "4", 1⟩, ⟨"§ 13", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 13", "§ 4, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170130705
