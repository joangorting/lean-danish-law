import DkLaw.Basic

namespace DkLaw.D.B19980006505
open DkLaw

def law : Law :=
  ⟨"B19980006505", "/eli/lta/1998/65", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om opkrævning af gebyr for udstedelse af eksportcertifikater for lægemidler m.v.", "",
   (.node .leaf "1" ⟨"active", 1, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19980006505
