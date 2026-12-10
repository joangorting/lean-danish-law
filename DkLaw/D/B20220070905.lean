import DkLaw.Basic

namespace DkLaw.D.B20220070905
open DkLaw

def law : Law :=
  ⟨"B20220070905", "/eli/lta/2022/709", "BEKH",
   "Bekendtgørelse om undtagelse af udgifter fra udgiftslofterne i 2022 afledt af den russiske invasion af Ukraine", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20220070905
