import DkLaw.Basic

namespace DkLaw.D.B19960002003
open DkLaw

def law : Law :=
  ⟨"B19960002003", "/eli/lta/1996/20", "ANDH",
   "Anordning om visse forholdsregler over for Serbien-Montenegro ('Forbundsrepublikken Jugoslavien') og de områder i Bosnien-Herzegovina der kontrolleres af de bosniske serberes styrker", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B19960002003
