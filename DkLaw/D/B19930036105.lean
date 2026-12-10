import DkLaw.Basic

namespace DkLaw.D.B19930036105
open DkLaw

def law : Law :=
  ⟨"B19930036105", "/eli/lta/1993/361", "BEKH",
   "Bekendtgørelse om undtagelse af de ferske enge, som efter Tøndermarskloven er udlagt i omdrift, fra den generelle beskyttelse i naturbeskyttelseslovens § 3", "",
   (.node .leaf "1" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19930036105
