import DkLaw.Basic

namespace DkLaw.D.B19890025505
open DkLaw

def law : Law :=
  ⟨"B19890025505", "/eli/lta/1989/255", "BEKH",
   "Bekendtgørelse om ændringer af landets inddeling i kommuner og amtskommuner", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890025505
