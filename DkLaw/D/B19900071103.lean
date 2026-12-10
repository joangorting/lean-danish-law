import DkLaw.Basic

namespace DkLaw.D.B19900071103
open DkLaw

def law : Law :=
  ⟨"B19900071103", "/eli/lta/1990/711", "ANDH",
   "Anordning om ophævelse af anordning nr. 414 af 21. august 1975 om Pastoralseminariet VI MARGRETHE DEN ANDEN, af Guds Nåde Danmarks Dronning, gør vitterligt:", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19900071103
