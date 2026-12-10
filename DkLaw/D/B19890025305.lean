import DkLaw.Basic

namespace DkLaw.D.B19890025305
open DkLaw

def law : Law :=
  ⟨"B19890025305", "/eli/lta/1989/253", "BEKH",
   "Bekendtgørelse om anvendelse af overenskomst af 28. oktober 1988 mellem Kongeriget Danmark og Den Socialistiske Forbundsrepublik Jugoslavien om gensidig overførelse af domfældte med henblik på strafaf", "",
   (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19890025305
