import DkLaw.Basic

namespace DkLaw.D.B19210031005
open DkLaw

def law : Law :=
  ⟨"B19210031005", "/eli/lta/1921/310", "BEKH",
   "Bekendtgørelse om fredning af det 'Dansk Botanisk Forening' tilhørende areal af Hammer Bakker, Matr. Nr. 1b, 1c, og 1bo af Attrupgaard i Hammer Sogn under Aalborg Amt.", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19210031005
